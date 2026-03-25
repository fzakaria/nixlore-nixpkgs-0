From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: 3.19 -> 3.21
Date: Wed, 25 Mar 2026 16:05:31 +0000
Message-ID: <502793.c4127827053@nixpkgs.nixlore.dev>
In-Reply-To: <502793@nixpkgs.nixlore.dev>
References: <502793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502793#issuecomment-4127827053
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `sandbox-build-dir` setting is at its default value (`/build`), unquoted:
```console
$ nix --extra-experimental-features nix-command config show sandbox-build-dir
/build
```
> We could also check whether your `/etc/passwd` does actually contain quotes
```
$ nix-build -E 'with import <nixpkgs> {}; stdenv.mkDerivation { name = "test"; buildCommand = "cat /etc/passwd > $out"; }'
this derivation will be built:
  /nix/store/bqi36jzy9yasnza6jayxh8cs0kszaxqc-test.drv
building '/nix/store/bqi36jzy9yasnza6jayxh8cs0kszaxqc-test.drv'...
/nix/store/mgdbkbfhyy6mx04wp6ch2s0nz7a2y50f-test

$ cat /nix/store/mgdbkbfhyy6mx04wp6ch2s0nz7a2y50f-test
root:x:0:0:Nix build user:"/build":/noshell
nixbld:x:1000:100:Nix build user:"/build":/noshell
nobody:x:65534:65534:Nobody:/:/noshell
```
I think this is bug in Nix, and I haven't bisected it yet. Here's my investigation this morning, LLM-assisted.

In [`src/libstore/unix/build/linux-derivation-builder.cc` (lines 428-435)][builder]:
```cpp
writeFile(
    chrootRootDir / "etc" / "passwd",
    fmt("root:x:0:0:Nix build user:%3%:/noshell\n"
        "nixbld:x:%1%:%2%:Nix build user:%3%:/noshell\n"
        "nobody:x:65534:65534:Nobody:/:/noshell\n",
        sandboxUid(),
        sandboxGid(),
        store.config->getLocalSettings().sandboxBuildDir));
```
`sandboxBuildDir` has type [`AbsolutePath`][abspath], which inherits from
`std::filesystem::path`:
```cpp
struct AbsolutePath : std::filesystem::path
{
    using path::path;
    using path::operator=;
    // ...
};
```
`fmt()` uses `boost::format`, which formats arguments via `operator<<`. Per the
C++ standard ([fs.path.io]), `operator<<(os, p)` is equivalent to
`os << std::quoted(p.string())` -- it **always adds double quotes** around the
path. So `fmt("%3%", sandboxBuildDir)` produces `"/build"` instead of `/build`.

[fs.path.io]: https://eel.is/c++draft/fs.path.io

[`fmt.hh` (lines 28-35)][fmthh] has a guard to prevent `std::filesystem::path`
from being passed to `fmt()`:
```cpp
template<class F, typename T, typename... Args>
inline void formatHelper(F & f, const T & x, const Args &... args)
{
    static_assert(!std::is_same_v<std::remove_cvref_t<T>, std::filesystem::path>);
    // ...
}
```
But `AbsolutePath` is a derived type, not `std::filesystem::path` itself.
`std::is_same_v<AbsolutePath, std::filesystem::path>` is `false`, so the
assertion passes and the bug silently compiles. Sad times.

[builder]: https://github.com/NixOS/nix/blob/26842787496f2293c676fb36db38dacfd63497e0/src/libstore/unix/build/linux-derivation-builder.cc#L428-L435
[abspath]: https://github.com/NixOS/nix/blob/26842787496f2293c676fb36db38dacfd63497e0/src/libutil/include/nix/util/configuration.hh#L225
[fmthh]: https://github.com/NixOS/nix/blob/26842787496f2293c676fb36db38dacfd63497e0/src/libutil/include/nix/util/fmt.hh#L28-L35
[pathfmt]: https://github.com/NixOS/nix/blob/26842787496f2293c676fb36db38dacfd63497e0/src/libutil/include/nix/util/fmt.hh#L114

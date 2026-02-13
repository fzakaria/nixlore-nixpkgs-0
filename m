From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Fri, 13 Feb 2026 15:42:52 +0000
Message-ID: <489519.rc2804847921@nixpkgs.nixlore.dev>
In-Reply-To: <489519.rc2795541852@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.rc2795541852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2804847921
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -87,6 +88,7 @@ let
>        gnused
>        gnutar
>        gzip
> +      python3

Currently, I am working on a somewhat big project, so I don't have a small use-case.
The following might take a while to compile
https://github.com/The-OpenROAD-Project/OpenROAD
(comment out `"@llvm_toolchain//:all"` in `MODULE.bazel` as that is not compatible with nix; just use `pkgs.clang19Stdenv`)

Here is an example of a target that is a broken: the `py_test()` and requires both, python3 (to bootstrap that test and `bash` (`bazel_tools/tools/test/generate-xml.sh`))

```
bazel test -c opt //src/gpl/test:simple08
```

As I said, for now we should focus to support existing projects, and I work in the background to make the bazel and the whole infrastructure better in non-leaky hermeticity (e.g. getting Nix as a CI platform on bazel central registry).

Nothing is helped if we have a 'pure' bazel, but that is not usable in practice - in particular since we all want to encourage people working more towards using hermetic tools.

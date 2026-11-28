From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macfuse-stubs: Incorrect license & build from source instead
Date: Sat, 28 Nov 2026 14:05:22 +0000
Message-ID: <594580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594580
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Describe the bug

Currently, `macfuse-stubs` only ships `libfuse` headers, `.pc` files, and `.tbd` stubs, and it gets them by downloading the macFUSE installer (which is close-sourced), extracting the `libfuse` dylibs, and running `tapi stubify` on them.

Since the stub is [open-source and can be regenerated using Nix from building the library](https://github.com/macfuse/library), instead of pulling the binary installer (see below, Steps to reproduce). I suggest that we should just build from upstream source directly (and perhaps stop calling it `macfuse-stubs`, and rename/alias to something like `libfuse3-macfuse`)

Also, the license seems to be incorrect? It should be `lgpl21Only`, not `lgpl2Plus`? The repo's `COPYING.LIB` is LGPL 2.1 with no "or later". [(See also)](https://github.com/macfuse/library/blob/58cd7951e81792ae66833b1d4899c996249cb6cb/LICENSE)

(Note: libfuse 2 is on support/libfuse-2.9, and the macfuse-5.1.3 tag pins a9bce70 (2.9.9); libfuse 3 is on support/libfuse-3.17, and the tag pins 58cd795 (3.17.4))

Also, I think the current name and description ("Build time stubs for FUSE on macOS") don't make it clear that the package is actually exporting `libfuse`.

### Steps to reproduce

First of all, write to `libfuse.nix`:

```nix
let
  pkgs = (builtins.getFlake "nixpkgs").legacyPackages.${builtins.currentSystem};
  src = rev: hash: pkgs.fetchFromGitHub { owner = "macfuse"; repo = "library"; inherit rev hash; };
in
{
  fuse2 = pkgs.stdenv.mkDerivation {
    pname = "macfuse-libfuse2";
    version = "2.9.9";
    src = src "a9bce7029419b104f45231b550b29763d918c3ac" "sha256-9/F+j3fUEojl6MqcJEKoYymQhr+u+xDfHfn68Qt0nH0=";
    nativeBuildInputs = with pkgs; [ autoreconfHook pkg-config gettext ];
    buildInputs = with pkgs; [ libiconv darwin.ICU ];
    preAutoreconf = "touch config.rpath";
    configureFlags = [ "--disable-example" "--disable-util" ];
  };
  fuse3 = pkgs.stdenv.mkDerivation {
    pname = "macfuse-libfuse3";
    version = "3.17.4";
    src = src "58cd7951e81792ae66833b1d4899c996249cb6cb" "sha256-7ESQUGK86TybBGdVm5F7+saVYlwLFOPc87/D3/WhSR4=";
    nativeBuildInputs = with pkgs; [ meson ninja pkg-config ];
    buildInputs = with pkgs; [ libiconv darwin.ICU ];
    mesonFlags = [ "-Dutils=false" "-Dexamples=false" "-Dtests=false" ];
  };
}
```

There should be no diff bet. how `macfuse-stubs`, `macfuse-libfuse2` and `macfuse-libfuse3` exports.

```bash
dmg=$(nix build --no-link --print-out-paths nixpkgs#macfuse-stubs.src)
nix shell nixpkgs#undmg nixpkgs#xar nixpkgs#cpio -c sh -c "
  undmg $dmg && xar -xf 'Install macFUSE.pkg' && mkdir core && cd core && gunzip -dc ../Core.pkg/Payload | cpio -i"

nix build --impure -f libfuse.nix fuse2 -o src-fuse2
nix build --impure -f libfuse.nix fuse3 -o src-fuse3

nm -gU -arch arm64 core/usr/local/lib/libfuse.2.dylib | wc -l
nm -gU src-fuse2/lib/libfuse.2.dylib | wc -l
nm -gU -arch arm64 core/usr/local/lib/libfuse3.4.dylib | wc -l
nm -gU src-fuse3/lib/libfuse3.4.dylib | wc -l
```

The output of the four nm commands:
```
194
194
221
221
```

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.aarch64-darwin;

      src =
        rev: hash:
        pkgs.fetchFromGitHub {
          owner = "macfuse";
          repo = "library";
          inherit rev hash;
        };

      fuse2 = pkgs.stdenv.mkDerivation {
        pname = "macfuse-libfuse2";
        version = "2.9.9";
        src = src "a9bce7029419b104f45231b550b29763d918c3ac" "sha256-9/F+j3fUEojl6MqcJEKoYymQhr+u+xDfHfn68Qt0nH0=";
        nativeBuildInputs = with pkgs; [ autoreconfHook pkg-config gettext ];
        buildInputs = with pkgs; [ libiconv darwin.ICU ];
        preAutoreconf = "touch config.rpath";
        configureFlags = [ "--disable-example" "--disable-util" ];
      };

      fuse3 = pkgs.stdenv.mkDerivation {
        pname = "macfuse-libfuse3";
        version = "3.17.4";
        src = src "58cd7951e81792ae66833b1d4899c996249cb6cb" "sha256-7ESQUGK86TybBGdVm5F7+saVYlwLFOPc87/D3/WhSR4=";
        nativeBuildInputs = with pkgs; [ meson ninja pkg-config ];
        buildInputs = with pkgs; [ libiconv darwin.ICU ];
        mesonFlags = [ "-Dutils=false" "-Dexamples=false" "-Dtests=false" ];
      };
    in
    {
      packages.aarch64-darwin.default =
        pkgs.runCommandCC "compare"
          {
            nativeBuildInputs = with pkgs; [ undmg xar cpio ];
          }
          ''
            undmg ${pkgs.macfuse-stubs.src}
            xar -xf 'Install macFUSE.pkg'
            gunzip -dc Core.pkg/Payload | cpio -i
            count() { nm -gU -arch arm64 "$1" | wc -l; }
            {
              echo "libfuse.2.dylib  macFUSE $(count usr/local/lib/libfuse.2.dylib)  source $(count ${fuse2}/lib/libfuse.2.dylib)"
              echo "libfuse3.4.dylib macFUSE $(count usr/local/lib/libfuse3.4.dylib)  source $(count ${fuse3}/lib/libfuse3.4.dylib)"
            } > $out
          '';
    };
}
```

### Expected behaviour

libfuse.2.dylib  macFUSE 194  source 194
libfuse3.4.dylib macFUSE 221  source 221

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

As in `Describe the bug`

### System metadata


~ ❯ nix-shell -p nix-info --run "nix-info -m"                                                                               1h 3m 52s
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/pnaxjrf9985fmjbb70w7b3x5m4xx6rls-source`


### Notify maintainers

@NixOS/darwin-maintainers
@midchildan 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594580

From: "bligneri" <bligneri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: _1password-gui: chrome_crashpad_handler can't load libglib-2.0; 8.12.42 aborts at startup (SIGTRAP)
Date: Wed, 21 Oct 2026 03:53:28 +0000
Message-ID: <576668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576668
X-GitHub-Login: bligneri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

share/1password/chrome_crashpad_handler isn't given libglib-2.0.so.0. 8.12.40, the current package, tolerates it. 8.12.42 aborts at startup with SIGTRAP and nothing in its log. Most likely the newer Electron refuses to run without a working crashpad handler. The next version bump will probably hit this.

### Steps to reproduce

1. Override _1password-gui (nixos-unstable) to 8.12.42 (src = https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.42.x64.tar.gz).
2. Run 1password:
…/share/1password/chrome_crashpad_handler: error while loading shared libraries: libglib-2.0.so.0: cannot open shared object file
   The process dumps core with SIGTRAP; it's the same on Wayland and X11, with or without --no-sandbox and --disable-gpu.

### Minimal reproducer

```nix

{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/02c087f3fe673c9e317f206a627cb6b910336dbe";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
    in
    {
      packages.${system} = {
        # stock 8.12.40: crashpad handler already lacks libglib (tolerated)
        stock = pkgs._1password-gui;
        # 8.12.42: same packaging, aborts at startup with SIGTRAP
        default = pkgs._1password-gui.overrideAttrs (_: rec {
          version = "8.12.42";
          src = pkgs.fetchurl {
            url = "https://downloads.1password.com/linux/tar/stable/x86_64/1password-${version}.x64.tar.gz";
            sha256 = "1phqhim7r6ywlgnfms5lbkrsy0dy22fhg6kk112gvmixsldlvric";
          };
        });
      };
    };
}

```

### Expected behaviour

1password GUI and CLI can be launched and work

### Screenshots

( I needed the latest version 8-12-42)

$ ldd …/1password-8.12.40/share/1password/chrome_crashpad_handler | grep glib
        libglib-2.0.so.0 => not found
$ ldd …/1password-8.12.42/share/1password/chrome_crashpad_handler | grep glib
        libglib-2.0.so.0 => not found

### Relevant log output

```console

```

### Additional context

Add glib to the wrapper's library path (or add glib to the existing LD_LIBRARY_PATH / runtimeDependencies):
nativeBuildInputs = old.nativeBuildInputs ++ [ makeWrapper ];
postFixup = (old.postFixup or "") + ''
  wrapProgram $out/bin/1password --prefix LD_LIBRARY_PATH : ${glib.out}/lib
'';
With that, 8.12.42 starts, the vault opens and the SSH agent works.

### System metadata

NixOS 26.05 (26.05.12297.cd4ea8d57de1), kernel 6.18.57, Hyprland 0.55.4 (Wayland), NVIDIA 595.71.05. Package taken from nixos-unstable, overridden to 8.12.42.

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/576668

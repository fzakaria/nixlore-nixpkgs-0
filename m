From: "kephas" <kephas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontforge-gtk: crash on malloc error
Date: Thu, 24 Jul 2025 20:25:23 +0000
Message-ID: <428151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428151
X-GitHub-Login: kephas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`fontforge` in `fontforge-gtk` crashes whe  opening the fonts in `material-symbols` (possibly others).

### Steps to reproduce

Write the following `crash-fontforge-gtk.nix`:
```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/tags/25.05.tar.gz") {} }:

let crash-script = pkgs.writeShellScriptBin "crash-fontforge-gtk"
''
${pkgs.fontforge-gtk}/bin/fontforge ${pkgs.material-symbols}/share/fonts/woff2/MaterialSymbolsOutlined.woff2
'';
in  
pkgs.mkShell {
  packages = [ crash-script ];
}
```
Run:
```sh
nix-shell --run crash-fontforge-gtk crash-fontforge-gtk.nix
```
### Expected behaviour

Fontforge should open the font file (or report an error gracefully…)

### Screenshots
```sh
~$ nix-shell --run crash-fontforge-gtk crash-fontforge-gtk.nix                                                                                                    jeu. 24 juil. 2025 22:08:14
Copyright (c) 2000-2023. See AUTHORS for Contributors.
 License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
 with many parts BSD <http://fontforge.org/license.html>. Please read LICENSE.
 Version: 20230101
 Based on sources from 2023-01-01 00:00 UTC-ML-D-GDK3.
malloc(): corrupted top size
/nix/store/g8qr9gbah1qhjvcyqvzj597pgr9icr3b-crash-fontforge-gtk/bin/crash-fontforge-gtk: line 2: 2913866 Aborted                 (core dumped) /nix/store/qvmfppxhj2b10kb8ia3hkzk0vc9k9qqy-fontforge-20230101/bin/fontforge /nix/store/qqdjqvd9lvnnyv9c1i7dxjpibggsj74j-material-symbols-4.0.0-unstable-2024-05-17/share/fonts/woff2/MaterialSymbolsOutlined.woff2
```
```sh
~$ nix-shell crash-fontforge-gtk.nix
[nix-shell:~/]$ fontforge /nix/store/qqdjqvd9lvnnyv9c1i7dxjpibggsj74j-material-symbols-4.0.0-unstable-2024-05-17/share/fonts/woff2/MaterialSymbolsSharp.woff2 
Copyright (c) 2000-2023. See AUTHORS for Contributors.
 License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
 with many parts BSD <http://fontforge.org/license.html>. Please read LICENSE.
 Version: 20230101
 Based on sources from 2023-01-01 00:00 UTC-ML-D-GDK3.
Fatal glibc error: malloc.c:2599 (sysmalloc): assertion failed: (old_top == initial_top (av) && old_size == 0) || ((unsigned long) (old_size) >= MINSIZE && prev_inuse (old_top) && ((unsigned long) old_end & (pagesize - 1)) == 0)
Aborted (core dumped)
```
### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.805766.7a732ed41ca0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/qa93f633xr6nxcx4075qwrn18n8bbl6k-nixos-25.05/nixos`
```
### Notify maintainers

@philiptaron @UlyssesZh

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428151

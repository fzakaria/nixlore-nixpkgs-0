From: "datbtw" <datbtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5-with-addons fails to bundle lib/fcitx5/*.so from single-output addon packages (e.g. fcitx5-lotus)
Date: Wed, 29 Jul 2026 06:09:39 +0000
Message-ID: <546972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546972
X-GitHub-Login: datbtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When adding a third-party fcitx5 addon package (single `out` output, containing
both `share/fcitx5/addon/*.conf` and `lib/fcitx5/*.so`) via
`i18n.inputMethod.fcitx5.addons`, the resulting `fcitx5-with-addons` wrapper
correctly includes the addon's `.conf` metadata file, but does **not** include
the corresponding `.so` shared library. This causes fcitx5 to fail loading the
addon at runtime with:

    Could not locate library liblotus.so for addon lotus.

### Steps to reproduce
1. Add a third-party fcitx5 addon package to config:
   ```nix
   i18n.inputMethod = {
     enable = true;
     type = "fcitx5";
     fcitx5.addons = with pkgs; [ fcitx5-gtk fcitx5-lotus ];
   };
(package: github.com/LotusInputMethod/fcitx5-lotus, version 3.4.0, single
out output containing both share/fcitx5/addon/lotus.conf and
lib/fcitx5/liblotus.so)
2. sudo nixos-rebuild switch, logout/login
3. Run fcitx5 -d and observe the log
### Evidence
```
$ find /nix/store/kc51l...-fcitx5-lotus-3.4.0 -iname "liblotus*"
/nix/store/kc51l...-fcitx5-lotus-3.4.0/lib/fcitx5/liblotus.so

$ find /nix/store/l8g7d...-fcitx5-with-addons-5.1.21 -iname "liblotus*"
(no output — file missing from wrapped closure)

$ nix eval nixpkgs#fcitx5-lotus.outputs --json
["out"]
```
Confirms this isn't a multi-output packaging issue on the addon's side — the
.so exists in the addon derivation's out output but is dropped somewhere
in pkgs/tools/inputmethods/fcitx5/with-addons.nix during the join/wrap step.
Workaround
Manually setting FCITX_ADDON_DIRS to the addon package's lib/fcitx5
directory fixes the issue:
environment.sessionVariables.FCITX_ADDON_DIRS = "${pkgs.fcitx5-lotus}/lib/fcitx5";
After this, fcitx5 -d logs Loaded addon lotus successfully.
System info
NixOS channel: nixos-unstable, 26.11pre1040357.e2587caef70c
nixpkgs commit: d10ce5fd5962dc368e2c4cc8df6c9c645fe8dc68 (2026-07-28)
System: x86_64-linux
fcitx5-with-addons version: 5.1.21
Addon package: fcitx5-lotus 3.4.0 (external flake: github:LotusInputMethod/fcitx5-lotus, not in nixpkgs)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546972

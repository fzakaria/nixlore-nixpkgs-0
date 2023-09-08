From: "benhiemer" <benhiemer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: networkmanager-vpnc
Date: Fri, 08 Sep 2023 07:59:40 +0000
Message-ID: <253980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253980
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

Use this as `default.nix`
```
let 
  pkgs = import <nixpkgs> {};
  networkmanager-vpnc = pkgs.networkmanager-vpnc.override { withGnome = false; };
in
networkmanager-vpnc
```
and then run:
`nix-build`

### Build log
```
...
In file included from auth-dialog/main.c:23:
./shared/nm-default.h:49:10: fatal error: nm-version.h: No such file or directory
   49 | #include "nm-version.h"
      |          ^~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [Makefile:1724: auth-dialog/nm_vpnc_auth_dialog-main.o] Error 1
make[2]: Leaving directory '/build/NetworkManager-vpnc-1.2.8'
make[1]: *** [Makefile:1944: all-recursive] Error 1
make[1]: Leaving directory '/build/NetworkManager-vpnc-1.2.8'
make: *** [Makefile:1151: all] Error 2
error: builder for '/nix/store/l1yiyf75b1diwfvxa4r83mnb12w56asz-NetworkManager-vpnc-1.2.8.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from auth-dialog/main.c:23:
       > ./shared/nm-default.h:49:10: fatal error: nm-version.h: No such file or directory
       >    49 | #include "nm-version.h"
       >       |          ^~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:1724: auth-dialog/nm_vpnc_auth_dialog-main.o] Error 1
       > make[2]: Leaving directory '/build/NetworkManager-vpnc-1.2.8'
       > make[1]: *** [Makefile:1944: all-recursive] Error 1
       > make[1]: Leaving directory '/build/NetworkManager-vpnc-1.2.8'
       > make: *** [Makefile:1151: all] Error 2
       For full logs, run 'nix log /nix/store/l1yiyf75b1diwfvxa4r83mnb12w56asz-NetworkManager-vpnc-1.2.8.drv'.
```
Full report: https://gist.github.com/benhiemer/b975e3bbb242f1d633aa47e2848a4317

### Additional context

Searching for the error message, you can find this: https://gitlab.gnome.org/GNOME/NetworkManager-vpnc/-/issues/7

Feel free to ask if I forgot important information. Thank you.

### Notify maintainers

@domenkozar @obadz @maxeaubrey

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0, NixOS, 23.11 (Tapir), 23.11.20230830.e7f38be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253980

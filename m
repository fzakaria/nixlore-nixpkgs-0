From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] evil-winrm: 3.5 -> 3.7, fix kerberos issue, add ssl provider support
Date: Tue, 14 Oct 2025 18:36:06 +0000
Message-ID: <452021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452021
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- I continue with [Iynaix's PR](https://github.com/NixOS/nixpkgs/pull/324530). That pr solves the following [ISSUE](https://github.com/NixOS/nixpkgs/issues/255276).

- Fixed a kerberos Issue related to `libgssapi_krb5.so.2`.

- Updated evil-winrm package to the [latest available version (3.7)
](https://github.com/Hackplayers/evil-winrm/releases/tag/v3.7)
```nushell
Error: An error of type LoadError happened, message is Could not open library 'libgssapi_krb5.so.2': libgssapi_krb5.so.2: cannot open shared object file: No such file or directory.
Searched in <system library path>
```
To reproduce the bug:
```nu
# This need a krb5.conf available
evil-winrm -i <IP> -k -u <USER> -r <DOMAIN>
```
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/452021
base-commit: 8a41f2d9a20000f9be2c634c273cee915ebf309d

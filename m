From: "yuxqiu" <yuxqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensnitch-ui: fails to automatically apply dark theme
Date: Thu, 04 Dec 2025 09:48:20 +0000
Message-ID: <467791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467791
X-GitHub-Login: yuxqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`opensnitch-ui` does not automatically apply a dark theme when `QT_QPA_PLATFORMTHEME=gtk3` and a dark GTK theme such as `Adwaita-dark` is in use, whereas the official RPM package (from the upstream repository) detects the dark GTK theme correctly and switches to dark mode automatically.

### Steps to reproduce

1. Configure Home Manager with the following relevant settings:

   ```nix
   gtk = {
     enable = true;
     theme = {
       name = "Adwaita-dark";
       package = pkgs.gnome-themes-extra;
     };
     iconTheme = {
       name = "Adwaita";
       package = pkgs.adwaita-icon-theme;
     };
     cursorTheme = {
       name = "Adwaita";
       size = 24;
       package = pkgs.adwaita-icon-theme;
     };
     colorScheme = "dark";
   };

   qt = {
     enable = true;
     platformTheme.name = "gtk3";
   };
   ```
2. Launch `opensnitch-ui`.

### Expected behaviour

Dark theme is automatically applied

### Screenshots

Expected dark theme:

https://github.com/user-attachments/assets/32637e14-588c-417a-a415-5b30e38af6fd

Observed light theme:

https://github.com/user-attachments/assets/c0c3b4c4-5ef2-4e99-8acf-95a597476db8

### Relevant log output

Log from opensnitch-ui installed from nixpkgs:
```console
WARNING:root:qt_material must be imported after PySide or PyQt!
Loaded network aliases from /nix/store/phf8l1c9pj1sc04m8471wdvqnj9d2yhf-opensnitch-ui-1.7.2/lib/python3.13/site-packages/opensnitch/utils/network_aliases/network_aliases.json
	 ~ OpenSnitch GUI - 1.7.2 ~
	protobuf: 6.33.1 - grpc: 1.76.0
--------------------------------------------------

QT_AUTO_SCREEN_SCALE_FACTOR: True
QT_QPA_PLATFORM: wayland
gRPC Max Message Length: 4MiB
                  Bytes: 4194304
is new file, or IN MEMORY, setting initial schema version
setting schema version to: 3
setting schema version to: 3
Setting journal_mode:  OFF
Setting DB memory optimizations
schema version: 3
db schema is up to date
actions.__init__ exception: [Errno 17] File exists: '/home/yuxqiu/.config//opensnitch/actions/'
actions.__init__ exception: [Errno 17] File exists: '/home/yuxqiu/.config//opensnitch/actions/'
Loading translations: /nix/store/phf8l1c9pj1sc04m8471wdvqnj9d2yhf-opensnitch-ui-1.7.2/lib/python3.13/site-packages/opensnitch/utils/../i18n locale: en_US
using IPASN DB: /nix/store/rg8pqld6zfsbv60d436y23gvg3k0gw5p-python3.13-pyasn-1.6.2/lib/python3.13/site-packages/pyasn/data/ipasn_20140513_v12.dat.gz
actions.__init__ exception: [Errno 17] File exists: '/home/yuxqiu/.config//opensnitch/actions/'
Using server address: unix:///tmp/osui.sock auth type: simple
Setting daemon DefaultAction to: deny
new node connected, listening for client responses... /local
[Nodes]:   reply notification not in the list: 0
```
Log from opensnitch-ui installed from rpm:
```console
/usr/lib/python3/dist-packages/opensnitch/utils/themes/themes.py:118: SyntaxWarning: 'return' in a 'finally' block
  return themes
Themes not available. Install qt-material if you want to change GUI's appearance: pip3 install qt-material.
Loaded network aliases from /usr/lib/python3/dist-packages/opensnitch/utils/network_aliases/network_aliases.json
/usr/lib/python3/dist-packages/opensnitch/dialogs/stats.py:1130: SyntaxWarning: 'return' in a 'finally' block
  return True
/usr/lib/python3/dist-packages/opensnitch/dialogs/stats.py:1202: SyntaxWarning: 'return' in a 'finally' block
  return True
/usr/lib/python3/dist-packages/opensnitch/dialogs/stats.py:1316: SyntaxWarning: 'return' in a 'finally' block
  return True
/usr/lib/python3/dist-packages/opensnitch/dialogs/stats.py:1367: SyntaxWarning: 'return' in a 'finally' block
  return True
/usr/lib/python3/dist-packages/opensnitch/dialogs/stats.py:3450: SyntaxWarning: 'return' in a 'finally' block
  return qstr
	 ~ OpenSnitch GUI - 1.7.2 ~
	protobuf: 3.19.6 - grpc: 1.48.4
--------------------------------------------------

QT_AUTO_SCREEN_SCALE_FACTOR: True
QT_QPA_PLATFORM: wayland
gRPC Max Message Length: 4MiB
                  Bytes: 4194304
is new file, or IN MEMORY, setting initial schema version
setting schema version to: 3
setting schema version to: 3
Setting journal_mode:  OFF
Setting DB memory optimizations
schema version: 3
db schema is up to date
actions.__init__ exception: [Errno 17] File exists: '/home/yuxqiu/.config//opensnitch/actions/'
actions.__init__ exception: [Errno 17] File exists: '/home/yuxqiu/.config//opensnitch/actions/'
Loading translations: /usr/lib/python3/dist-packages/opensnitch/utils/../i18n locale: en_US
exception loading ipasn db: No module named 'pyasn'
Install python3-pyasn to display IP's network name.
actions.__init__ exception: [Errno 17] File exists: '/home/yuxqiu/.config//opensnitch/actions/'
Using server address: unix:///tmp/osui.sock auth type: simple
Setting daemon DefaultAction to: deny
new node connected, listening for client responses... ///tmp/osui.sock
[Nodes]:   reply notification not in the list: 0
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.17.9-400.asahi.fc43.aarch64+16k, Fedora Linux Asahi Remix, 43 (Forty Three Prerelease), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/vnrrzq0vf5m2432a3bcgw0r6vw3rrfx8-source`

### Notify maintainers

@onny @grimmauld

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467791

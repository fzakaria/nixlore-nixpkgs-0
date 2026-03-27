From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freedv: RADEV1 mode fails to find numpy and closes
Date: Fri, 27 Mar 2026 07:24:10 +0000
Message-ID: <503972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503972
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Running FreeDV with the default settings causes a fatal error:
```
model file:
import_array returned: -1
ModuleNotFoundError: No module named 'numpy'
Error: importing radae_txe
```
It seems to not be built properly with the numpy Python package.

### Steps to reproduce

1. Run `nix-shell -p freedv` and launch `freedv`.
2. Click "OK" on the settings window to proceed with defaults.
3. Click "Start Modem" to attempt to process sound.
4. The program dies with the error message above.

### Expected behaviour

FreeDV should process sound like it does in the other modes.

### Screenshots

Non-working mode (25.11 version):

https://github.com/user-attachments/assets/7833f7cb-be66-4711-8f7c-ae9a9af143e5

On the master branch version (also non-working):

https://github.com/user-attachments/assets/654b43e8-1b8b-4c97-9ac0-cfdce5f833da

### Relevant log output
```console
[nix-shell:~]$ freedv
00:06:27 [1] INFO /build/source/src/main.cpp:498: FreeDV version 2.0.2 starting
Gdk-Message: 00:06:27.925: Unable to load sb_h_double_arrow from the cursor theme

(freedv:113729): Gtk-WARNING **: 00:06:27.930: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/bullet-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.
00:06:27 [2] INFO /build/source/src/topFrame.cpp:1036: Set voice keyer button label to Start Voice &Keyer
voicekeyer
00:06:27 [3] INFO /build/source/src/main.cpp:1252: Using RADE API version 1
00:06:28 [4] INFO /build/source/src/util/TcpConnectionHandler.cpp:147: Attempting connection to qso.freedv.org port 80
00:06:28 [5] INFO /build/source/src/util/TcpConnectionHandler.cpp:708: attempting to resolve qso.freedv.org:80 using family 10
00:06:28 [6] INFO /build/source/src/util/TcpConnectionHandler.cpp:182: waiting for DNS
00:06:28 [7] INFO /build/source/src/util/TcpConnectionHandler.cpp:708: attempting to resolve qso.freedv.org:80 using family 2
00:06:28 [8] INFO /build/source/src/util/TcpConnectionHandler.cpp:725: resolution of qso.freedv.org:80 using family 10 complete
00:06:28 [9] INFO /build/source/src/util/TcpConnectionHandler.cpp:189: some DNS results are available (v4 = 0, v6 = 1)
00:06:28 [10] INFO /build/source/src/util/TcpConnectionHandler.cpp:227: starting with IPv6 connection
00:06:28 [11] INFO /build/source/src/util/TcpConnectionHandler.cpp:301: attempting connection to 2602:fffa:fff:108a:216:3eff:fe32:ba39
00:06:28 [12] INFO /build/source/src/util/TcpConnectionHandler.cpp:725: resolution of qso.freedv.org:80 using family 2 complete
00:06:28 [13] WARN /build/source/src/util/TcpConnectionHandler.cpp:322: cannot start connection to 2602:fffa:fff:108a:216:3eff:fe32:ba39 (err=101: Network is unreachable)
00:06:28 [14] INFO /build/source/src/util/TcpConnectionHandler.cpp:301: attempting connection to 208.85.243.198

(freedv:113729): Gtk-WARNING **: 00:06:28.056: Negative content width -3 (allocation 31, extents 17x17) while allocating gadget (node button, owner GtkToggleButton)

(freedv:113729): Gtk-WARNING **: 00:06:28.056: Negative content width -3 (allocation 31, extents 17x17) while allocating gadget (node button, owner GtkToggleButton)

(freedv:113729): Gtk-WARNING **: 00:06:28.056: Negative content width -3 (allocation 31, extents 17x17) while allocating gadget (node button, owner GtkToggleButton)

(freedv:113729): Gtk-WARNING **: 00:06:28.056: Negative content width -3 (allocation 31, extents 17x17) while allocating gadget (node button, owner GtkToggleButton)
00:06:28 [15] INFO /build/source/src/util/TcpConnectionHandler.cpp:430: connection succeeded to 208.85.243.198
00:06:28 [16] INFO /build/source/src/util/ulog_logger.h:138: [connect] Successful connection
00:06:28 [17] INFO /build/source/src/util/ulog_logger.h:127: [connect] WebSocket Connection iostream transport v-2 "WebSocket++/0.8.2" /socket.io/?EIO=4&transport=websocket 101
00:06:28 [18] INFO /build/source/src/util/SocketIoClient.cpp:189: engine.io open
00:06:28 [19] INFO /build/source/src/util/SocketIoClient.cpp:250: socket.io connect
model file:
import_array returned: -1
ModuleNotFoundError: No module named 'numpy'
Error: importing radae_txe
```
### Additional context

I tried on a dedicated nixos laptop as well as under WSL Ubuntu. Also tried the latest nixpkgs master.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gxjjp82k7rnsvzlps4yzk0r79yhmshgc-nixpkgs`

### Notify maintainers

@wegank @illdefined

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503972

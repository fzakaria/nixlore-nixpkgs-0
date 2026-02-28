From: "fuchsi3010" <fuchsi3010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki 25.09.2: missing qt6.qtwebchannel runtime dependency
Date: Sat, 28 Feb 2026 21:42:48 +0000
Message-ID: <495318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495318
X-GitHub-Login: fuchsi3010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`anki` 25.09.2 fails to launch at runtime with:
```
from PyQt6.QtWebChannel import QWebChannel
ImportError: libQt6WebChannel.so.6: cannot open shared object file: No such file or directory
```
Full traceback:
```
File "aqt/__init__.py", line 65, in <module>
    from aqt import gui_hooks
File "aqt/gui_hooks.py", line 11, in <module>
    from _aqt.hooks import *
File "_aqt/hooks.py", line 18, in <module>
    from aqt.qt import QDialog, QEvent, QMenu, QModelIndex, QWidget, QMimeData
File "aqt/qt/__init__.py", line 19, in <module>
    from .qt6 import *
File "aqt/qt/qt6.py", line 17, in <module>
    from PyQt6.QtWebChannel import QWebChannel
ImportError: libQt6WebChannel.so.6: cannot open shared object file: No such file or directory
```
The tests also fail during collection with the same error.

## Fix

`qt6.qtwebchannel` needs to be added to `buildInputs` in `pkgs/by-name/an/anki/package.nix`.

## Metadata

- **nixpkgs channel:** unstable (nixos-26.05)
- **system:** x86_64-linux
- **anki version:** 25.09.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495318

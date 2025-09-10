From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 5.7.2 -> 5.8.0
Date: Wed, 10 Sep 2025 09:22:26 +0000
Message-ID: <439813.c3274089172@nixpkgs.nixlore.dev>
In-Reply-To: <439813@nixpkgs.nixlore.dev>
References: <439813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439813#issuecomment-3274089172
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this update broke yubioath-flutter.. now yubioath-flutter always gets stuck at "The Helper process isn't responding", with the following traceback:
```
11:09:50.244 [helper] ERROR: Traceback (most recent call last):
11:09:50.244 [helper] ERROR:   File "/nix/store/9pj4nk0qri5g3qyb4mi7a26iaqi32fq2-yubioath-flutter-helper-7.2.3/bin/.authenticator-helper-wrapped", line 18, in <module>
11:09:50.244 [helper] ERROR:     from helper import run_rpc_pipes, run_rpc_socket
11:09:50.244 [helper] ERROR:   File "/nix/store/9pj4nk0qri5g3qyb4mi7a26iaqi32fq2-yubioath-flutter-helper-7.2.3/lib/python3.13/site-packages/helper/__init__.py", line 16, in <module>
11:09:50.244 [helper] ERROR:     from .device import RootNode
11:09:50.244 [helper] ERROR:   File "/nix/store/9pj4nk0qri5g3qyb4mi7a26iaqi32fq2-yubioath-flutter-helper-7.2.3/lib/python3.13/site-packages/helper/device.py", line 24, in <module>
11:09:50.244 [helper] ERROR:     from .fido import Ctap2Node
11:09:50.244 [helper] ERROR:   File "/nix/store/9pj4nk0qri5g3qyb4mi7a26iaqi32fq2-yubioath-flutter-helper-7.2.3/lib/python3.13/site-packages/helper/fido.py", line 30, in <module>
11:09:50.244 [helper] ERROR:     from ykman.hid import list_ctap_devices as list_ctap
11:09:50.244 [helper] ERROR:   File "/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/hid/__init__.py", line 38, in <module>
11:09:50.244 [helper] ERROR:     from .fido import list_ctap_devices
11:09:50.244 [helper] ERROR:   File "/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/hid/fido.py", line 9, in <module>
11:09:50.244 [helper] ERROR:     from ..device import YkmanDevice
11:09:50.244 [helper] ERROR:   File "/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/device.py", line 48, in <module>
11:09:50.244 [helper] ERROR:     from .hid import (
11:09:50.244 [helper] ERROR:         list_ctap_devices as _list_ctap_devices,
11:09:50.244 [helper] ERROR:     )
11:09:50.244 [helper] ERROR: ImportError: cannot import name 'list_ctap_devices' from partially initialized module 'ykman.hid' (most likely due to a circular import) (/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/hid/__init__.py)
11:10:02.655 [desktop.init] INFO: Copying log to clipboard (7.2.3)...
```
I can also reproduce the same error locally by trying to import `ykman.hid`...
```
$ nix-shell -p yubikey-manager -p python3 --run "python -c 'import ykman.hid'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import ykman.hid
  File "/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/hid/__init__.py", line 38, in <module>
    from .fido import list_ctap_devices
  File "/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/hid/fido.py", line 9, in <module>
    from ..device import YkmanDevice
  File "/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/device.py", line 48, in <module>
    from .hid import (
        list_ctap_devices as _list_ctap_devices,
    )
ImportError: cannot import name 'list_ctap_devices' from partially initialized module 'ykman.hid' (most likely due to a circular import) (/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/hid/__init__.py)
```
Curiously, the ykman CLI still works fine.

For now, I'd like to revert this PR.

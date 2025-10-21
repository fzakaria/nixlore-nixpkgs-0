From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: 1.1.14 -> 1.1.15
Date: Tue, 21 Oct 2025 22:19:57 +0000
Message-ID: <454301.r3362925371@nixpkgs.nixlore.dev>
In-Reply-To: <454301@nixpkgs.nixlore.dev>
References: <454301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454301#pullrequestreview-3362925371
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There seems to be some upstream breakage in 1.1.15 related to my mouse, and it cannot be configured anymore. The nixpkgs master version (solaar 1.1.14) works.

https://github.com/user-attachments/assets/bf37735a-99fa-422e-812e-9655c4183785

stdout/stderr
```

Notification service is not available: Namespace Notify not available
rules cannot access modifier keys in Wayland, accessing process only works on GNOME with Solaar Gnome extension installed
Notification service is not available: Namespace Notify not available
Fontconfig warning: using without calling FcInit()
Traceback (most recent call last):
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/logitech_receiver/device.py", line 395, in battery
    feature, battery = result
    ^^^^^^^^^^^^^^^^
TypeError: cannot unpack non-iterable int object

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/solaar/ui/window.py", line 386, in _device_selected
    _update_info_panel(device, full=True)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/solaar/ui/window.py", line 778, in _update_info_panel
    _update_device_panel(device, _info._device, _info._buttons, full)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/solaar/ui/window.py", line 665, in _update_device_panel
    device.read_battery()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/logitech_receiver/device.py", line 430, in read_battery
    battery = self.battery()
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/logitech_receiver/device.py", line 401, in battery
    self.persister["_battery"] = result.value
                                 ^^^^^^^^^^^^
AttributeError: 'int' object has no attribute 'value'
Exception in thread SolaarListener:hidraw3:
Traceback (most recent call last):
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/logitech_receiver/device.py", line 395, in battery
    feature, battery = result
    ^^^^^^^^^^^^^^^^
TypeError: cannot unpack non-iterable int object

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/threading.py", line 1043, in _bootstrap_inner
    self.run()
    ~~~~~~~~^^
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/logitech_receiver/listener.py", line 137, in run
    self.receiver.changed(active=True, reason="initialization")
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/logitech_receiver/device.py", line 458, in changed
    self.read_battery()  # battery information may have changed so try to read it now
    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/logitech_receiver/device.py", line 430, in read_battery
    battery = self.battery()
  File "/nix/store/vvd3vlqc0vcmvp3cb5pmfyjnh3f1na72-solaar-1.1.15/lib/python3.13/site-packages/logitech_receiver/device.py", line 401, in battery
    self.persister["_battery"] = result.value
                                 ^^^^^^^^^^^^
AttributeError: 'int' object has no attribute 'value'

```

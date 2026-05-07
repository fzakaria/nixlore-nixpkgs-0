From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plover_5: 5.0.0.dev2 -> 5.3.0, fix darwin build
Date: Thu, 07 May 2026 04:55:37 +0000
Message-ID: <514946.c4394252001@nixpkgs.nixlore.dev>
In-Reply-To: <514946@nixpkgs.nixlore.dev>
References: <514946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514946#issuecomment-4394252001
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run github:eclairevoyant/nixpkgs-contrib/plover-bump#plover_5` seems to be failing for me on Linux.
```
Unexpected error: Traceback (most recent call last):
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/scripts/main.py", line 150, in main
    code = gui.main(config, controller)
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 125, in main
    app = Application(config, controller, use_qt_notifications)
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 61, in __init__
    config, controller, KeyboardEmulation()
                        ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/oslayer/linux/keyboardcontrol_uinput.py", line 56, in __init__
    self._ui = UInput(res)
               ~~~~~~^^^^^
  File "/nix/store/akam61ssxbnnjil288z2n4jgqwm4wbhd-python3.13-evdev-1.9.3/lib/python3.13/site-packages/evdev/uinput.py", line 152, in __init__
    self._verify()
    ~~~~~~~~~~~~^^
  File "/nix/store/akam61ssxbnnjil288z2n4jgqwm4wbhd-python3.13-evdev-1.9.3/lib/python3.13/site-packages/evdev/uinput.py", line 285, in _verify
    raise UInputError(msg.format(self.devnode))
evdev.uinput.UInputError: "/dev/uinput" cannot be opened for writing

2026-05-06 21:54:56,890 [MainThread] ERROR: Qt GUI error
Traceback (most recent call last):
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/scripts/main.py", line 150, in main
    code = gui.main(config, controller)
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 125, in main
    app = Application(config, controller, use_qt_notifications)
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 61, in __init__
    config, controller, KeyboardEmulation()
                        ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/oslayer/linux/keyboardcontrol_uinput.py", line 56, in __init__
    self._ui = UInput(res)
               ~~~~~~^^^^^
  File "/nix/store/akam61ssxbnnjil288z2n4jgqwm4wbhd-python3.13-evdev-1.9.3/lib/python3.13/site-packages/evdev/uinput.py", line 152, in __init__
    self._verify()
    ~~~~~~~~~~~~^^
  File "/nix/store/akam61ssxbnnjil288z2n4jgqwm4wbhd-python3.13-evdev-1.9.3/lib/python3.13/site-packages/evdev/uinput.py", line 285, in _verify
    raise UInputError(msg.format(self.devnode))
evdev.uinput.UInputError: "/dev/uinput" cannot be opened for writing

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/bin/.plover-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/scripts/main.py", line 170, in main
    gui.show_error("Unexpected error", traceback.format_exc())
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nbmk5km6bf4nl85jyy60jpkaq1f7hpc4-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 90, in show_error
    app = QApplication([])
RuntimeError: libshiboken: Please destroy the QApplication singleton before creating a new QApplication instance.
```
No plover instance is running (checked with btop)

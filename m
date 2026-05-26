From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openrazer
Date: Tue, 26 May 2026 12:19:48 +0000
Message-ID: <523973.c4544008639@nixpkgs.nixlore.dev>
In-Reply-To: <523973@nixpkgs.nixlore.dev>
References: <523973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523973#issuecomment-4544008639
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the same issue on a regular Linux 6.18 kernel:

```
$ nix log /nix/store/5b8ljdcicrdgs6w10rzaw4hbjy55cs6p-openrazer-3.12.2-6.18.33.drv
Using udevCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pyzwriipajkqywa0a61iq3yzf3a677b1-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash CC=/nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/bin/gcc LD=/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld AR=/nix/store/788mx070y81zjlg5i>

:: Compiling OpenRazer kernel modules
========================================
make -C /nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/build M=/build/source/driver modules
make[1]: Entering directory '/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/build'
make[2]: Entering directory '/build/source/driver'
  CC [M]  razerkbd_driver.o
  CC [M]  razercommon.o
  CC [M]  razerchromacommon.o
  CC [M]  razermouse_driver.o
  CC [M]  razerkraken_driver.o
  CC [M]  razeraccessory_driver.o
razerkbd_driver.c: In function 'razer_raw_event_bitfield':
razerkbd_driver.c:4837:29: error: too few arguments to function 'hid_report_raw_event'; expected 6, have 5
 4837 |                             hid_report_raw_event(hdev, HID_INPUT_REPORT, xdata, sizeof(xdata), 0);
      |                             ^~~~~~~~~~~~~~~~~~~~
In file included from razerkbd_driver.c:11:
/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/source/include/linux/hid.h:1263:5: note: declared here
 1263 | int hid_report_raw_event(struct hid_device *hid, enum hid_report_type type, u8 *data,
      |     ^~~~~~~~~~~~~~~~~~~~
razerkbd_driver.c:4841:29: error: too few arguments to function 'hid_report_raw_event'; expected 6, have 5
 4841 |                             hid_report_raw_event(hdev, HID_INPUT_REPORT, xdata, sizeof(xdata), 0);
      |                             ^~~~~~~~~~~~~~~~~~~~
/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/source/include/linux/hid.h:1263:5: note: declared here
 1263 | int hid_report_raw_event(struct hid_device *hid, enum hid_report_type type, u8 *data,
      |     ^~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/source/scripts/Makefile.build:287: razerkbd_driver.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/source/Makefile:2026: .] Error 2
make[2]: *** [/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source/driver'
make[1]: *** [/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/build'
make: *** [Makefile:38: driver] Error 2
```

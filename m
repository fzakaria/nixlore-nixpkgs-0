From: "Valkryst" <Valkryst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaycal: Python-related failure when starting calibration.
Date: Thu, 02 Oct 2025 19:38:22 +0000
Message-ID: <448007.c3362677974@nixpkgs.nixlore.dev>
In-Reply-To: <448007@nixpkgs.nixlore.dev>
References: <448007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448007#issuecomment-3362677974
X-GitHub-Login: Valkryst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you scroll all the way to the bottom, it looks like DisplayCAL partially works when run as root, but it's not able to install the (drivers?) for the Spyder2 because it can't write to a folder in the `/nix/store` dir.

### Overlaying Unstable DisplayCAL

I haven't done this before, so I did use an LLM to explain how to use DisplayCAL from the unstable channel. It suggested adding the following to my `configuration.nix` file:
```nix
nixpkgs.overlays = [
    (final: prev: {
        displaycal = (import <unstable> { system = "x86_64-linux"; }).displaycal;
    })
];
```
I verified that this worked by running `displaycal` on the CLI and watching the terminal output the following:
```
Acquired lock file: <DisplayCAL.main.AppLock object at 0x7f32234f2900>
displaycal 3.9.17 2025-09-11T10:20:26Z
nixos 25.05 warbler x86_64
Python 3.13.7 (main, Aug 14 2025, 11:12:11) [GCC 14.3.0]
Faulthandler 
wxPython 4.2.3 gtk3 (phoenix) wxWidgets 3.2.8
Encoding: utf-8
File system encoding: utf-8
Loading /home/valkryst/.config/DisplayCAL/DisplayCAL.ini
Existing client using port 15411
Connecting to 15411...
Connection to 127.0.0.1:15411 failed: [Errno 111] Connection refused
listening
writing to lock file: port: 42965
/nix/store/cvs196fwv2ara7cr9n1k7gjgbkcw9d63-displaycal-3.9.17/lib/python3.13/site-packages/DisplayCAL/colord.py:40: Warning: DBusObjectError('org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ColorManager was not provided by any .service files: org.freedesktop.ColorManager')
  warnings.warn(safe_str(exception), Warning)
Starting up...
Audio module: wx 4.2.3
Enumerating display devices and communication ports...
/nix/store/gppnsrniq53d2a542qzp8l9djb3ll77s-argyllcms-3.4.1/bin
ArgyllCMS 3.4.1
Argyll has virtual display support
...ok.
Checking video card gamma table access for display 1...
...ok.
Initializing GUI...

input_value_clipping_bmp should have been hidden
output_profile_ctrl should have been hidden
instrument_name: Spyder2
display_name   : Monitor 1, Output DP-3
...ok.
Ready.
Setting up scripting host at 127.0.0.1:42965
Check for application update...
DisplayCAL is up-to-date.
ArgyllCMS is up-to-date.
```
After that, I [verified](https://search.nixos.org/packages?channel=unstable&query=displaycal) that 3.9.17 is version from the unstable channel.

### Rootless Test

After running `displaycal` from the terminal, I was immediately met with the following dialog for which I clicked "Auto".

https://github.com/user-attachments/assets/aa30db44-4e4b-4930-af78-006743d2f173

That resulted in the following modal and CLI output:

https://github.com/user-attachments/assets/b07cc9ed-8a3a-4a54-92c7-4637a9dee5b7
```
Using CA file /etc/ssl/certs/ca-certificates.crt
Connecting to https://displaycal.net:443...

https://displaycal.net/icd → https://displaycal.net/iColorDisplay_DeviceCorrections.txt
Import colorimeter corrections from other display profiling software...
/home/valkryst/.local/share/DisplayCAL/dl/iColorDisplay_DeviceCorrections.txt
results: (False, None, None, None)
```
I checked that my monitor and the Spyder2 were selected, as you can see below:

https://github.com/user-attachments/assets/024e54ff-f99e-4664-8732-aff0bb11741a

From there, I clicked "Calibrate & Profile" which hid the main window and caused the measurement area window to be displayed:

https://github.com/user-attachments/assets/b926e72a-7490-4928-9234-de75648ff3e4

After clicking "Start measurement" a window quickly appeared and disappeared, then the main window returned with the following modal and CLI output:

https://github.com/user-attachments/assets/2babf6d5-6dca-4d9e-8c8e-b2f53ef393aa
```
sing CA file /etc/ssl/certs/ca-certificates.crt
Connecting to https://displaycal.net:443...

https://displaycal.net/icd → https://displaycal.net/iColorDisplay_DeviceCorrections.txt
Import colorimeter corrections from other display profiling software...
/home/valkryst/.local/share/DisplayCAL/dl/iColorDisplay_DeviceCorrections.txt
results: (False, None, None, None)
Reloading /home/valkryst/.config/DisplayCAL/DisplayCAL.ini
--------------------------------------------------------------------------------
Calibrate & profile
Detecting output levels range...
DisplayCAL: Inhibited org.freedesktop.ScreenSaver
DisplayCAL: Inhibited org.freedesktop.PowerManagement.Inhibit
--------------------------------------------------------------------------------
Session log: 0_16

Working directory:
  /
   tmp/
    DisplayCAL-54mer21h/

Command line:
  /nix/store/gppnsrniq53d2a542qzp8l9djb3ll77s-argyllcms-3.4.1/bin/dispread
    -v
    -k
    /nix/store/cvs196fwv2ara7cr9n1k7gjgbkcw9d63-displaycal-
      3.9.17/share/DisplayCAL/linear.cal
    -d1
    -c1
    -yl
    -P0.5,0.5,1.5
    0_16

DisplayCAL: Starting interaction with subprocess
Number of patches = 3
Setting up the instrument
usb_open_port: open '/dev/bus/usb/003/015' config 1 failed (-1) (Permissions ?)
usb_open_port: open '/dev/bus/usb/003/015' config 1 failed (-1) (Permissions ?)
dispread: Error - new_disprd failed with 'Instrument Access Failed'
DisplayCAL: Reached EOF (OK)
dispread exitcode: 1
...aborted.
DisplayCAL: Uninhibited org.freedesktop.ScreenSaver
DisplayCAL: Uninhibited org.freedesktop.PowerManagement.Inhibit
```
All of the above led me to believe that `displaycal` needed to be run as root.

### Root Test

After running `displaycal` from the terminal, I was immediately met with the following dialog for which I clicked "Auto". I also noted some differences in the CLI output on boot.

https://github.com/user-attachments/assets/f9f8307c-f080-4e8c-a3dc-d1b35332eb93
```
Acquired lock file: <DisplayCAL.main.AppLock object at 0x7f95703ee7b0>
displaycal 3.9.17 2025-09-11T10:20:26Z
nixos 25.05 warbler x86_64
Python 3.13.7 (main, Aug 14 2025, 11:12:11) [GCC 14.3.0]
Faulthandler 
wxPython 4.2.3 gtk3 (phoenix) wxWidgets 3.2.8
Encoding: utf-8
File system encoding: utf-8
Loading /root/.config/DisplayCAL/DisplayCAL.ini
listening
writing to lock file: port: 15411
/nix/store/cvs196fwv2ara7cr9n1k7gjgbkcw9d63-displaycal-3.9.17/lib/python3.13/site-packages/DisplayCAL/colord.py:40: Warning: DBusObjectError('org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ColorManager was not provided by any .service files: org.freedesktop.ColorManager')
  warnings.warn(safe_str(exception), Warning)
Starting up...
Audio module: wx 4.2.3
Enumerating display devices and communication ports...
/nix/store/gppnsrniq53d2a542qzp8l9djb3ll77s-argyllcms-3.4.1/bin
ArgyllCMS 3.4.1
Argyll has virtual display support
...ok.
Checking video card gamma table access for display 1...
Verify: 'test.cal' IS loaded (discrepancy 0.0%)
...ok.
Initializing GUI...

input_value_clipping_bmp should have been hidden
output_profile_ctrl should have been hidden
instrument_name: Spyder2
display_name   : Monitor 1, Output DP-3
...ok.
Ready.
Setting up scripting host at 127.0.0.1:15411
Check for application update...
DisplayCAL is up-to-date.
ArgyllCMS is up-to-date.
```
After clicking "Auto", the following messageless error modal and CLI output appeared:

https://github.com/user-attachments/assets/ecf47d91-3c76-480e-b0fd-2a5e433efd42
```
Working directory:
  /
   root/
    .local/
     share/
      DisplayCAL/
       dl/

Command line:
  /nix/store/gppnsrniq53d2a542qzp8l9djb3ll77s-argyllcms-3.4.1/bin/oeminst
    -v
    spyd2

Loading file 'spyd2'..done'spyd2' seems to be a .dll fileReturning 'spyd2PLD.bin' length 6817 from 'spyd2'Wrote '/home/valkryst/.local/share/ArgyllCMS/spyd2PLD.bin' 6817 bytes
oeminst exitcode: 0
```
The same "Enable Spyder 2 Colorimeter..." modal appeared again. This time, I clicked "Cancel" and another modal appeared. I clicked "Auto" for the following modal:

https://github.com/user-attachments/assets/6b060226-c4f7-4f76-85ad-170cfd7b88f9

After clicking "Auto", the following modal and CLI output appeared:
```
Using CA file /etc/ssl/certs/ca-certificates.crt
Connecting to https://displaycal.net:443...

https://displaycal.net/icd → https://displaycal.net/iColorDisplay_DeviceCorrections.txt
results: (Error("The directory “/nix/store/cvs196fwv2ara7cr9n1k7gjgbkcw9d63-displaycal-3.9.17/share/ArgyllCMS” could not be created. Maybe there are access restrictions. Please allow writing access or choose another directory.\n\n[Errno 30] Read-only file system: '/nix/store/cvs196fwv2ara7cr9n1k7gjgbkcw9d63-displaycal-3.9.17/share/ArgyllCMS'"), None, None, None)
┌──────────────────────────────────────────────────────────────────────────────┐
│ The directory                                                                │
│ “/nix/store/cvs196fwv2ara7cr9n1k7gjgbkcw9d63-displaycal-3.9.17/share/ArgyllCMS” │
│ could not be created. Maybe there are access restrictions. Please allow      │
│ writing access or choose another directory.                                  │
│                                                                              │
│ [Errno 30] Read-only file system:                                            │
│ '/nix/store/cvs196fwv2ara7cr9n1k7gjgbkcw9d63-displaycal-3.9.17/share/ArgyllCMS' │
└──────────────────────────────────────────────────────────────────────────────┘
```
https://github.com/user-attachments/assets/ff879c5c-3a7e-4cfe-92f9-d7cecd2dccc6

From this point, it's possible to click "Calibrate & Profile" and it'll start to calibrate, but it'll get stuck `DisplayCAL: Waiting for send buffer` and spin forever.

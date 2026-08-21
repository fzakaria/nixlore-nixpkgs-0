From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run killpower driver as root
Date: Fri, 21 Aug 2026 19:22:48 +0000
Message-ID: <552701.c5374270761@nixpkgs.nixlore.dev>
In-Reply-To: <552701@nixpkgs.nixlore.dev>
References: <552701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552701#issuecomment-5374270761
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jack-kelly: Before applying the backport, I tested UPS shutdown on my system. My UPS shuts down correctly even without this PR; the only difference I could see was that after applying this PR, the following line does not appear anymore during shutdown:
```
Can't chdir to /var/lib/nut (but we do not require that to force shutdown): Permission denied
```
(See full shutdown log output at the end of this message.)

In your PR message there's this line that probably is the reason your UPS doesn't shut down:
```
libusb1: Could not open any HID devices: insufficient permissions on everything
```
I wonder why you get that and I don't. Is your UPS not getting picked up by the NUT udev rules that the NixOS module enables?

Here's the last part of my shutdown log:

Before
<pre>
Aug 21 20:25:28 srv1 systemd[1]: systemd-tmpfiles-setup-dev-early.service: Deactivated successfully.
Aug 21 20:25:28 srv1 systemd[1]: Stopped Create Static Device Nodes in /dev gracefully.
Aug 21 20:25:28 srv1 systemd[1]: Reached target System Shutdown.
Aug 21 20:25:28 srv1 systemd[1]: Starting UPS Kill Power...
Aug 21 20:25:28 srv1 upsdrvctl[15305]: Network UPS Tools upsdrvctl - UPS driver controller 2.8.4 release
Aug 21 20:25:28 srv1 upsdrvctl[15306]: Network UPS Tools 2.8.4 release - Generic HID driver 0.67
Aug 21 20:25:28 srv1 upsdrvctl[15306]: USB communication driver (libusb 1.0) 0.50
Aug 21 20:25:28 srv1 upsdrvctl[15306]: Can't chdir to /var/lib/nut (but we do not require that to force shutdown): Permission denied
Aug 21 20:25:28 srv1 upsdrvctl[15306]: Can't open /var/lib/nut/usbhid-ups-eaton3s: Permission denied
Aug 21 20:25:31 srv1 upsdrvctl[15306]: Using subdriver: MGE HID 1.55
Aug 21 20:25:33 srv1 upsdrvctl[15306]: Initiating UPS [eaton3s] shutdown
Aug 21 20:25:33 srv1 upsdrvctl[15306]: instcmd: attempting an operation [load.on.delay] [30 (30.000000)] which may impact power state on [eaton3s]
Aug 21 20:25:33 srv1 usbhid-ups[15306]: Initiating UPS [eaton3s] shutdown
Aug 21 20:25:33 srv1 usbhid-ups[15306]: instcmd: attempting an operation [load.on.delay] [30 (30.000000)] which may impact power state on [eaton3s]
Aug 21 20:25:33 srv1 upsdrvctl[15306]: instcmd: attempting a power state change operation [load.off.delay] [20 (20.000000)] on [eaton3s]
Aug 21 20:25:33 srv1 usbhid-ups[15306]: instcmd: attempting a power state change operation [load.off.delay] [20 (20.000000)] on [eaton3s]
Aug 21 20:25:33 srv1 upsdrvctl[15306]: Shutdown successful with 'shutdown.return'
Aug 21 20:25:33 srv1 upsdrvctl[15306]: UPS [eaton3s]: shutdown request was successful with 'shutdown.default'
Aug 21 20:25:33 srv1 usbhid-ups[15306]: Shutdown successful with 'shutdown.return'
Aug 21 20:25:33 srv1 usbhid-ups[15306]: UPS [eaton3s]: shutdown request was successful with 'shutdown.default'
Aug 21 20:25:33 srv1 upsdrvctl[15306]: upsnotify: notify about state NOTIFY_STATE_STOPPING with libsystemd: was requested, but not running as a service unit now, will not spam more about it
Aug 21 20:25:33 srv1 usbhid-ups[15306]: upsnotify: notify about state NOTIFY_STATE_STOPPING with libsystemd: was requested, but not running as a service unit now, will not spam more about it
Aug 21 20:25:33 srv1 upsdrvctl[15305]: WARNING: /nix/store/9i2sfzladvjqg3cy1zcnj70cdxma6g0w-nut-2.8.4/bin/upsdrvctl was called directly on a system with systemd support.
Aug 21 20:25:33 srv1 upsdrvctl[15305]:     Please consider using 'upsdrvsvcctl' instead, to avoid conflicts with
Aug 21 20:25:33 srv1 upsdrvctl[15305]:     nut-driver service instances prepared by 'nut-driver-enumerator'!
Aug 21 20:25:33 srv1 systemd[1]: ups-killpower.service: Deactivated successfully.
Aug 21 20:25:33 srv1 systemd[1]: Finished UPS Kill Power.
Aug 21 20:25:33 srv1 systemd[1]: Reached target Late Shutdown Services.
Aug 21 20:25:33 srv1 systemd[1]: systemd-poweroff.service: Deactivated successfully.
Aug 21 20:25:33 srv1 systemd[1]: Finished System Power Off.
Aug 21 20:25:33 srv1 systemd[1]: Reached target System Power Off.
Aug 21 20:25:33 srv1 systemd[1]: Shutting down.
Aug 21 20:25:33 srv1 systemd-shutdown[1]: Syncing filesystems and block devices.
Aug 21 20:25:33 srv1 systemd-shutdown[1]: Sending SIGTERM to remaining processes...
Aug 21 20:25:33 srv1 systemd-journald[612]: Received SIGTERM from PID 1 (systemd-shutdow).
Aug 21 20:25:33 srv1 systemd-journald[612]: Journal stopped
</pre>

After
<pre>
Aug 21 20:59:09 srv1 systemd[1]: systemd-tmpfiles-setup-dev-early.service: Deactivated successfully.
Aug 21 20:59:09 srv1 systemd[1]: Stopped Create Static Device Nodes in /dev gracefully.
Aug 21 20:59:09 srv1 systemd[1]: Reached target System Shutdown.
Aug 21 20:59:09 srv1 systemd[1]: Starting UPS Kill Power...
Aug 21 20:59:09 srv1 upsdrvctl[11707]: Network UPS Tools upsdrvctl - UPS driver controller 2.8.4 release
Aug 21 20:59:09 srv1 upsdrvctl[11708]: Network UPS Tools 2.8.4 release - Generic HID driver 0.67
Aug 21 20:59:09 srv1 upsdrvctl[11708]: USB communication driver (libusb 1.0) 0.50
Aug 21 20:59:09 srv1 upsdrvctl[11708]: Can't open /var/lib/nut/usbhid-ups-eaton3s: No such file or directory
Aug 21 20:59:13 srv1 upsdrvctl[11708]: Using subdriver: MGE HID 1.55
Aug 21 20:59:14 srv1 upsdrvctl[11708]: Initiating UPS [eaton3s] shutdown
Aug 21 20:59:14 srv1 upsdrvctl[11708]: instcmd: attempting an operation [load.on.delay] [30 (30.000000)] which may impact power state on [eaton3s]
Aug 21 20:59:14 srv1 usbhid-ups[11708]: Initiating UPS [eaton3s] shutdown
Aug 21 20:59:14 srv1 usbhid-ups[11708]: instcmd: attempting an operation [load.on.delay] [30 (30.000000)] which may impact power state on [eaton3s]
Aug 21 20:59:14 srv1 upsdrvctl[11708]: instcmd: attempting a power state change operation [load.off.delay] [20 (20.000000)] on [eaton3s]
Aug 21 20:59:14 srv1 usbhid-ups[11708]: instcmd: attempting a power state change operation [load.off.delay] [20 (20.000000)] on [eaton3s]
Aug 21 20:59:14 srv1 upsdrvctl[11708]: Shutdown successful with 'shutdown.return'
Aug 21 20:59:14 srv1 upsdrvctl[11708]: UPS [eaton3s]: shutdown request was successful with 'shutdown.default'
Aug 21 20:59:14 srv1 usbhid-ups[11708]: Shutdown successful with 'shutdown.return'
Aug 21 20:59:14 srv1 usbhid-ups[11708]: UPS [eaton3s]: shutdown request was successful with 'shutdown.default'
Aug 21 20:59:14 srv1 usbhid-ups[11708]: upsnotify: notify about state NOTIFY_STATE_STOPPING with libsystemd: was requested, but not running as a service unit now, will not spam more about it
Aug 21 20:59:14 srv1 upsdrvctl[11708]: upsnotify: notify about state NOTIFY_STATE_STOPPING with libsystemd: was requested, but not running as a service unit now, will not spam more about it
Aug 21 20:59:14 srv1 upsdrvctl[11707]: WARNING: /nix/store/9i2sfzladvjqg3cy1zcnj70cdxma6g0w-nut-2.8.4/bin/upsdrvctl was called directly on a system with systemd support.
Aug 21 20:59:14 srv1 upsdrvctl[11707]:     Please consider using 'upsdrvsvcctl' instead, to avoid conflicts with
Aug 21 20:59:14 srv1 upsdrvctl[11707]:     nut-driver service instances prepared by 'nut-driver-enumerator'!
Aug 21 20:59:14 srv1 systemd[1]: ups-killpower.service: Deactivated successfully.
Aug 21 20:59:14 srv1 systemd[1]: Finished UPS Kill Power.
Aug 21 20:59:14 srv1 systemd[1]: Reached target Late Shutdown Services.
Aug 21 20:59:14 srv1 systemd[1]: systemd-poweroff.service: Deactivated successfully.
Aug 21 20:59:14 srv1 systemd[1]: Finished System Power Off.
Aug 21 20:59:14 srv1 systemd[1]: Reached target System Power Off.
Aug 21 20:59:14 srv1 systemd[1]: Shutting down.
Aug 21 20:59:15 srv1 systemd-shutdown[1]: Syncing filesystems and block devices.
Aug 21 20:59:15 srv1 systemd-shutdown[1]: Sending SIGTERM to remaining processes...
Aug 21 20:59:15 srv1 dnsmasq[3647]: exiting on receipt of SIGTERM
Aug 21 20:59:15 srv1 systemd-journald[611]: Received SIGTERM from PID 1 (systemd-shutdow).
Aug 21 20:59:15 srv1 systemd-journald[611]: Journal stopped
</pre>

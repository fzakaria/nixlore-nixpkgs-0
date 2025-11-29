From: "xerz-one" <xerz-one@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: version 49.1 unable to start
Date: Sat, 29 Nov 2025 18:27:43 +0000
Message-ID: <463561.c3591853450@nixpkgs.nixlore.dev>
In-Reply-To: <463561@nixpkgs.nixlore.dev>
References: <463561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463561#issuecomment-3591853450
X-GitHub-Login: xerz-one
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay. I enabled debugging and tested before rebooting, here's the full logs I got:
```console
Nov 29 18:09:45 adachi systemd[1]: Starting Display Manager...
Nov 29 18:09:45 adachi gdm[775498]: Gdm: Enabling debugging
Nov 29 18:09:45 adachi gdm[775498]: Gdm: Changing user:group to gdm:gdm
Nov 29 18:09:45 adachi systemd[1]: Started Display Manager.
Nov 29 18:09:45 adachi gdm[775498]: Gdm: Successfully connected to D-Bus
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmManager: GDM starting to manage displays
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: enumerating seats from logind
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: display for seat seat0 requested
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: Checking if udev has settled enough to support graphics.
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: Found primary PCI graphics adapter, proceeding.
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: udev has settled enough for graphics.
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: System supports graphics
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: Getting session type (prefers wayland, falling back: no)
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: New displays on seat0 will use wayland
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: id: (null)
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: seat id: (null)
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: session class: greeter
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: initial: no
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: allow timed login: yes
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: local: yes
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: supported session types: (null)
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: session type: wayland
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: supported session types: wayland:x11
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: seat id: seat0
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: initial: yes
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/620178432 to store
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: Managing display: /org/gnome/DisplayManager/Displays/620178432
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/620178432
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: Checking kernel command buffer initrd=\EFI\nixos\xkym1fjibzdd0634a85k7c1pr08dk67a-initrd-linux-6.18-rc2-initrd.efi init=/nix/store/jdy7wvp7nwic6w2g8wmr0am8kfb005k6-nixos-system-adachi-25.11.20251020.87848bf/init loglevel=4 lsm=landlock,yama,bpf
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: Failed to read kernel commandline: Could not match gnome.initial-setup= in kernel cmdline
Nov 29 18:09:45 adachi gdm[775498]: Gdm: doing initial setup? no
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: prepare display
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: Got automatic login details for display: 0
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDBusUtils: Registered DBus error domain 'gdm-session-worker-error-quark'
Nov 29 18:09:45 adachi gdm[775498]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmSession: Creating D-Bus server for worker for session
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/var/run/gdm/dbus/dbus-CtlXqpbC
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x24f78ba0)
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/var/run/gdm/dbus/dbus-CiMPiriq
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmSession: Setting display device: (null)
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmSession: Created user session for user 132 on display /org/gnome/DisplayManager/Displays/620178432 (seat seat0)
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: Running greeter
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: Creating greeter for (null) (null)
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLaunchEnvironment: Starting...
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLaunchEnvironment: Setting up run time dir /var/run/gdm/greeter
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLaunchEnvironment: Failed to set owner of /var/empty: Operation not permitted
Nov 29 18:09:45 adachi gdm[775498]: GLib-GObject: g_object_set: assertion 'G_IS_OBJECT (object)' failed
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: display status changed: 1
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT is 7 at startup
Nov 29 18:09:51 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:09:51 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 7 to 2
Nov 29 18:09:51 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Nov 29 18:09:52 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:09:52 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 2 to 1
Nov 29 18:09:52 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Nov 29 18:09:52 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:09:52 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 1 to 2
Nov 29 18:09:52 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Nov 29 18:10:01 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:10:01 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 2 to 1
Nov 29 18:10:01 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Nov 29 18:10:02 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:10:02 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 1 to 2
Nov 29 18:10:02 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Nov 29 18:10:08 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:10:08 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 2 to 1
Nov 29 18:10:08 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Nov 29 18:10:09 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:10:09 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 1 to 2
Nov 29 18:10:09 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Nov 29 18:10:09 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:10:09 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 2 to 3
Nov 29 18:10:09 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Nov 29 18:10:10 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:10:10 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 3 to 1
Nov 29 18:10:10 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Nov 29 18:10:36 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: received VT change event
Nov 29 18:10:36 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: VT changed from 1 to 2
Nov 29 18:10:36 adachi gdm[775498]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
```
The important part seems to be:
```console
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmDisplay: Creating greeter for (null) (null)
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLaunchEnvironment: Starting...
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLaunchEnvironment: Setting up run time dir /var/run/gdm/greeter
Nov 29 18:09:45 adachi gdm[775498]: Gdm: GdmLaunchEnvironment: Failed to set owner of /var/empty: Operation not permitted
```
It must be failing somewhere starting from here:

https://github.com/GNOME/gdm/blob/49.2/daemon/gdm-launch-environment.c#L368-L378

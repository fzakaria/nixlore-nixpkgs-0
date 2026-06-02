From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: unable to log in
Date: Tue, 02 Jun 2026 19:49:44 +0000
Message-ID: <490431.c4606467323@nixpkgs.nixlore.dev>
In-Reply-To: <490431@nixpkgs.nixlore.dev>
References: <490431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490431#issuecomment-4606467323
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is 1k lines of debug output. I don't know how to interpret it, however.

journalctl -b-1 display-manager (with gdb debug output)
```
jun 02 21:36:50 perscitia systemd[1]: Starting Display Manager...
jun 02 21:36:50 perscitia gdm[2002]: Gdm: Enabling debugging
jun 02 21:36:50 perscitia systemd[1]: Started Display Manager.
jun 02 21:36:50 perscitia gdm[2002]: Gdm: Successfully connected to D-Bus
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmManager: GDM starting to manage displays
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: enumerating seats from logind
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display for seat seat0 requested
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: Checking if udev has settled enough to support graphics.
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: Found primary PCI graphics adapter, proceeding.
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: udev has settled enough for graphics.
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: System supports graphics
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: id: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: session class: greeter
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: initial: no
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: autologin user: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: allow timed login: yes
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: local: yes
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: wayland:x11
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: seat0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: initial: yes
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/95797279153264 to store
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/95797279153264
jun 02 21:36:50 perscitia gdm[2002]: Gdm: doing initial setup? no
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: prepare display
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocating dynamic user gdm-greeter (GDM Greeter)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocated dynamic user 'gdm-greeter' (uid: 60578, home: /run/gdm/home/gdm-greeter)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDBusUtils: Registered DBus error domain 'gdm-session-worker-error-quark'
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-BFGFgjev
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208acb8510)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-19ldmhVk
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Created user session for user 60578 on display /org/gnome/DisplayManager/Displays/95797279153264 (seat seat0)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Running greeter
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Creating greeter for seat0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: Starting...
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-HQd1YBOu
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208acb7590)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-SaLH8xcJ
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: starting conversation gdm-launch-environment for session (0x57208acb7590)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Starting worker...
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-launch-environment] /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-session-worker
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 2008
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: selecting session 'gnome-greeter'
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: checking if file 'gnome-greeter.desktop' is wayland session: yes
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: setting session to type 'wayland'
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 1
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: received VT change event
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: VT is 1 at startup
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: Enabling debugging
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: connecting to address: unix:path=/run/gdm/dbus/dbus-HQd1YBOu
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDBusServer: new connection 0x7ca9ec000be0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Handling new connection from worker
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Authenticating new connection
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: worker connection is 0x7ca9ec000be0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-started signal
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Beginning initialization
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Conversation started
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-launch-environment username=gdm-greeter seat=seat0
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_EXTRA_DEVICE_ACCESS=render:accel'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_CLASS=greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
jun 02 21:36:50 perscitia gdm[2002]: GLib-GIO: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: authenticating user gdm-greeter
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: state AUTHENTICATED
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: state AUTHORIZED
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS=
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS='
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm-greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm-greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm-greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm/home/gdm-greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm/home/gdm-greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: state ACCREDITED
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: type wayland, program? yes, seat seat0
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: session display mode set to new-vt
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=wayland'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: saving account details for user gdm-greeter
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=1'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: state SESSION_OPENED
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-opened' signal
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter session opened
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: session id: c1
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations except for gdm-launch-environment
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: getting session command for file 'gnome-greeter.desktop'
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: 'gnome-greeter.desktop' registers self
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: getting desktop names for file 'gnome-greeter.desktop'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_PAPER=sv_SE.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NAME=sv_SE.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TIME=sv_SE.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MEASUREMENT=sv_SE.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MONETARY=sv_SE.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TELEPHONE=sv_SE.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_DESKTOP=gnome-greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NUMERIC=sv_SE.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDMSESSION=gnome-greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_ADDRESS=sv_SE.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DESKTOP_SESSION=gnome-greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_IDENTIFICATION=sv_SE.UTF-8'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: start program: /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session "gnome-session"
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: opening session for program '/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session'
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: jumping to VT 1
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: VT mode did not need to be fixed
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: session opened creating reply...
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: state SESSION_STARTED
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSession worker: watching pid 2049
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-started' signal with pid '2049'
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter started
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: child (pid:2049) done (status:70)
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: uninitializing PAM
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: GdmSessionWorker: state NONE
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-exited' signal with exit code '70'
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: stopping conversation gdm-launch-environment
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Stopping job pid:2008
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process 2008
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter exited: 70
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:50 perscitia gdm-launch-environment][2008]: Gdm: Worker finished
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 5
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display for seat seat0 requested
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: udev settled, boot up graphics available.
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: System supports graphics
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: id: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: session class: greeter
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: initial: no
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: autologin user: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: allow timed login: yes
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: local: yes
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: wayland:x11
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: seat0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: initial: yes
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/95797279120848 to store
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/95797279120848
jun 02 21:36:50 perscitia gdm[2002]: Gdm: doing initial setup? no
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: prepare display
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocating dynamic user gdm-greeter-2 (GDM Greeter)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocated dynamic user 'gdm-greeter-2' (uid: 60580, home: /run/gdm/home/gdm-greeter-2)
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-6eU43Q4g
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208acffe30)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-b1JYdAaV
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Created user session for user 60580 on display /org/gnome/DisplayManager/Displays/95797279120848 (seat seat0)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Running greeter
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Creating greeter for seat0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: Starting...
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-PXD6JS7O
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208ace6d80)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-34EYDH8X
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: starting conversation gdm-launch-environment for session (0x57208ace6d80)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Starting worker...
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-launch-environment] /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-session-worker
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 2062
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: selecting session 'gnome-greeter'
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: checking if file 'gnome-greeter.desktop' is wayland session: yes
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: setting session to type 'wayland'
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 1
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: child (pid:2008) done (status:0)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Worker job exited: 0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-stopped signal
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: conversation stopped
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2049
jun 02 21:36:50 perscitia gdm[2002]: Gdm: Child process -2049 was already dead.
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter stopped
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplayStore: Unreffing display: 0x57208acb5c70
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Disposing display
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2049
jun 02 21:36:50 perscitia gdm[2002]: Gdm: Child process -2049 was already dead.
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDynUserStore: Deallocating user 'gdm-greeter' (uid: 60578)
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/95797279153264
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: Enabling debugging
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: connecting to address: unix:path=/run/gdm/dbus/dbus-PXD6JS7O
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmDBusServer: new connection 0x7ca9ec000be0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Handling new connection from worker
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Authenticating new connection
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: worker connection is 0x7ca9ec000be0
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-started signal
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Beginning initialization
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: Conversation started
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-launch-environment username=gdm-greeter-2 seat=seat0
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_EXTRA_DEVICE_ACCESS=render:accel'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_CLASS=greeter'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: authenticating user gdm-greeter-2
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: state AUTHENTICATED
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: state AUTHORIZED
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS=
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS='
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm-greeter-2'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm-greeter-2'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm-greeter-2'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm/home/gdm-greeter-2'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm/home/gdm-greeter-2'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: state ACCREDITED
jun 02 21:36:50 perscitia gdm[2002]: Gdm: GdmSession: type wayland, program? yes, seat seat0
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: session display mode set to new-vt
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=wayland'
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: saving account details for user gdm-greeter-2
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
jun 02 21:36:50 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=1'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: state SESSION_OPENED
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-opened' signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter session opened
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: session id: c2
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations except for gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting session command for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: 'gnome-greeter.desktop' registers self
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting desktop names for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_PAPER=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NAME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TIME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MEASUREMENT=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MONETARY=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TELEPHONE=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_DESKTOP=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NUMERIC=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDMSESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_ADDRESS=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DESKTOP_SESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_IDENTIFICATION=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: start program: /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session "gnome-session"
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: opening session for program '/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session'
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: jumping to VT 1
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: VT mode did not need to be fixed
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: session opened creating reply...
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: state SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSession worker: watching pid 2091
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-started' signal with pid '2091'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter started
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: child (pid:2091) done (status:70)
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: uninitializing PAM
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: GdmSessionWorker: state NONE
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-exited' signal with exit code '70'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: stopping conversation gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Stopping job pid:2062
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process 2062
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter exited: 70
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm-launch-environment][2062]: Gdm: Worker finished
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 5
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display for seat seat0 requested
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: udev settled, boot up graphics available.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: System supports graphics
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: id: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: session class: greeter
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initial: no
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: autologin user: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: allow timed login: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: local: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: wayland:x11
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initial: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/95797279051968 to store
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/95797279051968
jun 02 21:36:51 perscitia gdm[2002]: Gdm: doing initial setup? no
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: prepare display
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocating dynamic user gdm-greeter (GDM Greeter)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocated dynamic user 'gdm-greeter' (uid: 60578, home: /run/gdm/home/gdm-greeter)
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-SxgR94mI
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208ace7d10)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-vPt1oo0q
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Created user session for user 60578 on display /org/gnome/DisplayManager/Displays/95797279051968 (seat seat0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Running greeter
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Creating greeter for seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: Starting...
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-KbUQT4t3
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208acf5070)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-LIsnkQuX
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: starting conversation gdm-launch-environment for session (0x57208acf5070)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Starting worker...
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-launch-environment] /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-session-worker
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 2104
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: selecting session 'gnome-greeter'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: checking if file 'gnome-greeter.desktop' is wayland session: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: setting session to type 'wayland'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 1
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: child (pid:2062) done (status:0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Worker job exited: 0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-stopped signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: conversation stopped
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2091
jun 02 21:36:51 perscitia gdm[2002]: Gdm: Child process -2091 was already dead.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter stopped
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplayStore: Unreffing display: 0x57208acaddd0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Disposing display
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2091
jun 02 21:36:51 perscitia gdm[2002]: Gdm: Child process -2091 was already dead.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Deallocating user 'gdm-greeter-2' (uid: 60580)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/95797279120848
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: Enabling debugging
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: connecting to address: unix:path=/run/gdm/dbus/dbus-KbUQT4t3
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDBusServer: new connection 0x7ca9ec000be0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Handling new connection from worker
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Authenticating new connection
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: worker connection is 0x7ca9ec000be0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-started signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Beginning initialization
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Conversation started
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-launch-environment username=gdm-greeter seat=seat0
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_EXTRA_DEVICE_ACCESS=render:accel'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_CLASS=greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: authenticating user gdm-greeter
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: state AUTHENTICATED
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: state AUTHORIZED
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS=
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS='
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm/home/gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm/home/gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: state ACCREDITED
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: type wayland, program? yes, seat seat0
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: session display mode set to new-vt
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=wayland'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: saving account details for user gdm-greeter
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=1'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: state SESSION_OPENED
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-opened' signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter session opened
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: session id: c3
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations except for gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting session command for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: 'gnome-greeter.desktop' registers self
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting desktop names for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_PAPER=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NAME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TIME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MEASUREMENT=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MONETARY=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TELEPHONE=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_DESKTOP=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NUMERIC=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDMSESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_ADDRESS=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DESKTOP_SESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_IDENTIFICATION=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: start program: /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session "gnome-session"
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: opening session for program '/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session'
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: jumping to VT 1
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: VT mode did not need to be fixed
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: session opened creating reply...
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: state SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSession worker: watching pid 2114
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-started' signal with pid '2114'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter started
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: child (pid:2114) done (status:70)
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: uninitializing PAM
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: GdmSessionWorker: state NONE
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-exited' signal with exit code '70'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: stopping conversation gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Stopping job pid:2104
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process 2104
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter exited: 70
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm-launch-environment][2104]: Gdm: Worker finished
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 5
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display for seat seat0 requested
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: udev settled, boot up graphics available.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: System supports graphics
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: id: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: session class: greeter
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initial: no
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: autologin user: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: allow timed login: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: local: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: wayland:x11
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initial: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/95797279370256 to store
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/95797279370256
jun 02 21:36:51 perscitia gdm[2002]: Gdm: doing initial setup? no
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: prepare display
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocating dynamic user gdm-greeter-2 (GDM Greeter)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocated dynamic user 'gdm-greeter-2' (uid: 60580, home: /run/gdm/home/gdm-greeter-2)
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-rAeRKL6E
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208ad049c0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-2fK71AYm
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Created user session for user 60580 on display /org/gnome/DisplayManager/Displays/95797279370256 (seat seat0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Running greeter
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Creating greeter for seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: Starting...
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-3PLXFMPy
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208acf9720)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-PpF48vUP
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: starting conversation gdm-launch-environment for session (0x57208acf9720)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Starting worker...
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-launch-environment] /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-session-worker
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 2123
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: selecting session 'gnome-greeter'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: checking if file 'gnome-greeter.desktop' is wayland session: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: setting session to type 'wayland'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 1
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: child (pid:2104) done (status:0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Worker job exited: 0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-stopped signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: conversation stopped
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2114
jun 02 21:36:51 perscitia gdm[2002]: Gdm: Child process -2114 was already dead.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter stopped
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplayStore: Unreffing display: 0x57208ac9d0c0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Disposing display
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2114
jun 02 21:36:51 perscitia gdm[2002]: Gdm: Child process -2114 was already dead.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Deallocating user 'gdm-greeter' (uid: 60578)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/95797279051968
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: Enabling debugging
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: connecting to address: unix:path=/run/gdm/dbus/dbus-3PLXFMPy
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDBusServer: new connection 0x7ca9ec000be0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Handling new connection from worker
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Authenticating new connection
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: worker connection is 0x7ca9ec000be0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-started signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Beginning initialization
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Conversation started
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-launch-environment username=gdm-greeter-2 seat=seat0
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_EXTRA_DEVICE_ACCESS=render:accel'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_CLASS=greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: authenticating user gdm-greeter-2
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: state AUTHENTICATED
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: state AUTHORIZED
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS=
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS='
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm/home/gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm/home/gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: state ACCREDITED
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: type wayland, program? yes, seat seat0
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: session display mode set to new-vt
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=wayland'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: saving account details for user gdm-greeter-2
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=1'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: state SESSION_OPENED
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-opened' signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter session opened
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: session id: c4
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations except for gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting session command for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: 'gnome-greeter.desktop' registers self
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting desktop names for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_PAPER=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NAME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TIME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MEASUREMENT=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MONETARY=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TELEPHONE=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_DESKTOP=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NUMERIC=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDMSESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_ADDRESS=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DESKTOP_SESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_IDENTIFICATION=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: start program: /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session "gnome-session"
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: opening session for program '/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session'
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: jumping to VT 1
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: VT mode did not need to be fixed
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: session opened creating reply...
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: state SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSession worker: watching pid 2133
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-started' signal with pid '2133'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter started
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: child (pid:2133) done (status:70)
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: uninitializing PAM
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: GdmSessionWorker: state NONE
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-exited' signal with exit code '70'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: stopping conversation gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Stopping job pid:2123
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process 2123
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter exited: 70
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm-launch-environment][2123]: Gdm: Worker finished
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 5
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display for seat seat0 requested
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: udev settled, boot up graphics available.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: System supports graphics
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: id: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: session class: greeter
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initial: no
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: autologin user: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: allow timed login: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: local: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: wayland:x11
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initial: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/95797279480720 to store
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/95797279480720
jun 02 21:36:51 perscitia gdm[2002]: Gdm: doing initial setup? no
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: prepare display
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocating dynamic user gdm-greeter (GDM Greeter)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocated dynamic user 'gdm-greeter' (uid: 60578, home: /run/gdm/home/gdm-greeter)
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-hGnE33gh
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208aced7b0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-IL2gmykG
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Created user session for user 60578 on display /org/gnome/DisplayManager/Displays/95797279480720 (seat seat0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Running greeter
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Creating greeter for seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: Starting...
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-A7cUfBq3
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208acf9d00)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-2eyucRCE
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: starting conversation gdm-launch-environment for session (0x57208acf9d00)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Starting worker...
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-launch-environment] /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-session-worker
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 2142
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: selecting session 'gnome-greeter'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: checking if file 'gnome-greeter.desktop' is wayland session: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: setting session to type 'wayland'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 1
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: child (pid:2123) done (status:0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Worker job exited: 0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-stopped signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: conversation stopped
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2133
jun 02 21:36:51 perscitia gdm[2002]: Gdm: Child process -2133 was already dead.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter stopped
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplayStore: Unreffing display: 0x57208aceac10
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Disposing display
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2133
jun 02 21:36:51 perscitia gdm[2002]: Gdm: Child process -2133 was already dead.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Deallocating user 'gdm-greeter-2' (uid: 60580)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/95797279370256
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: Enabling debugging
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: connecting to address: unix:path=/run/gdm/dbus/dbus-A7cUfBq3
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDBusServer: new connection 0x7ca9ec000be0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Handling new connection from worker
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Authenticating new connection
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: worker connection is 0x7ca9ec000be0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-started signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Beginning initialization
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Conversation started
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-launch-environment username=gdm-greeter seat=seat0
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_EXTRA_DEVICE_ACCESS=render:accel'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_CLASS=greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: authenticating user gdm-greeter
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: state AUTHENTICATED
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: state AUTHORIZED
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS=
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS='
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm/home/gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm/home/gdm-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: state ACCREDITED
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: type wayland, program? yes, seat seat0
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: session display mode set to new-vt
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=wayland'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: saving account details for user gdm-greeter
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=1'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: state SESSION_OPENED
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-opened' signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter session opened
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: session id: c5
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations except for gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting session command for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: 'gnome-greeter.desktop' registers self
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting desktop names for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_PAPER=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NAME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TIME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MEASUREMENT=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MONETARY=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TELEPHONE=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_DESKTOP=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NUMERIC=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDMSESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_ADDRESS=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DESKTOP_SESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_IDENTIFICATION=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: start program: /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session "gnome-session"
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: opening session for program '/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session'
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: jumping to VT 1
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: VT mode did not need to be fixed
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: session opened creating reply...
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: state SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSession worker: watching pid 2152
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-started' signal with pid '2152'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter started
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: child (pid:2152) done (status:70)
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: uninitializing PAM
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: GdmSessionWorker: state NONE
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-exited' signal with exit code '70'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: stopping conversation gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Stopping job pid:2142
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process 2142
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter exited: 70
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm-launch-environment][2142]: Gdm: Worker finished
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 5
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display for seat seat0 requested
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: udev settled, boot up graphics available.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: System supports graphics
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: id: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: session class: greeter
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initial: no
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: autologin user: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: allow timed login: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: local: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: supported session types: wayland:x11
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: seat id: seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initial: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/95797279370672 to store
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/95797279370672
jun 02 21:36:51 perscitia gdm[2002]: Gdm: doing initial setup? no
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: prepare display
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocating dynamic user gdm-greeter-2 (GDM Greeter)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Allocated dynamic user 'gdm-greeter-2' (uid: 60580, home: /run/gdm/home/gdm-greeter-2)
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-La16ALJa
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208ad06ae0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-aGqPNQgC
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Created user session for user 60580 on display /org/gnome/DisplayManager/Displays/95797279370672 (seat seat0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Running greeter
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Creating greeter for seat0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: Starting...
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for worker for session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/run/gdm/dbus/dbus-W0RePbmK
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x57208ad096c0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/run/gdm/dbus/dbus-8AjXaD7w
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Setting display device: (null)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: starting conversation gdm-launch-environment for session (0x57208ad096c0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Starting worker...
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-launch-environment] /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-session-worker
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 2161
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: selecting session 'gnome-greeter'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: checking if file 'gnome-greeter.desktop' is wayland session: yes
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: setting session to type 'wayland'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 1
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: child (pid:2142) done (status:0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Worker job exited: 0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-stopped signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLaunchEnvironment: conversation stopped
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2152
jun 02 21:36:51 perscitia gdm[2002]: Gdm: Child process -2152 was already dead.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter stopped
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplayStore: Unreffing display: 0x57208ad05b90
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Disposing display
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2152
jun 02 21:36:51 perscitia gdm[2002]: Gdm: Child process -2152 was already dead.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Deallocating user 'gdm-greeter' (uid: 60578)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/95797279480720
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: Enabling debugging
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: connecting to address: unix:path=/run/gdm/dbus/dbus-W0RePbmK
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDBusServer: new connection 0x7ca9ec000be0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Handling new connection from worker
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Authenticating new connection
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: worker connection is 0x7ca9ec000be0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting conversation-started signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Beginning initialization
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Conversation started
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-launch-environment username=gdm-greeter-2 seat=seat0
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_EXTRA_DEVICE_ACCESS=render:accel'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_CLASS=greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: authenticating user gdm-greeter-2
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: state AUTHENTICATED
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: state AUTHORIZED
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS=
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS='
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm/home/gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm/home/gdm-greeter-2'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: state ACCREDITED
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: type wayland, program? yes, seat seat0
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: session display mode set to new-vt
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=wayland'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: saving account details for user gdm-greeter-2
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=1'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: state SESSION_OPENED
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-opened' signal
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter session opened
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: session id: c6
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations except for gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting session command for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: 'gnome-greeter.desktop' registers self
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: getting desktop names for file 'gnome-greeter.desktop'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_PAPER=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NAME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TIME=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MEASUREMENT=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_MONETARY=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_TELEPHONE=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_DESKTOP=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_NUMERIC=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDMSESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_ADDRESS=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DESKTOP_SESSION=gnome-greeter'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LC_IDENTIFICATION=sv_SE.UTF-8'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: start program: /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session "gnome-session"
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: opening session for program '/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session'
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: jumping to VT 1
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: VT mode did not need to be fixed
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: session opened creating reply...
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: state SESSION_STARTED
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSession worker: watching pid 2171
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-started' signal with pid '2171'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter started
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: child (pid:2171) done (status:70)
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: uninitializing PAM
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: GdmSessionWorker: state NONE
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Emitting 'session-exited' signal with exit code '70'
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: stopping conversation gdm-launch-environment
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Stopping job pid:2161
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process 2161
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Greeter exited: 70
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: initiating display self-destruct
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm-launch-environment][2161]: Gdm: Worker finished
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: display status changed: 5
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: maximum number of display failures reached. Giving up.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplayStore: Unreffing display: 0x57208aceadb0
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Disposing display
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process -2171
jun 02 21:36:51 perscitia gdm[2002]: Gdm: Child process -2171 was already dead.
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Stopping job pid:2161
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: sending signal 15 to process 2161
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: Waiting on process 2161
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmCommon: process (pid:2161) done (status:0)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSessionWorkerJob: SessionWorkerJob died
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Disposing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Closing session
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmSession: Stopping all conversations
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDynUserStore: Deallocating user 'gdm-greeter-2' (uid: 60580)
jun 02 21:36:51 perscitia gdm[2002]: Gdm: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/95797279370672

```
-----

Correction: In my case gdm doesn't even start: after stage 2 there is a static cursor on the top-left while gdb fails in a loop, and the system is unresponsive. Perhaps a wholly different issue?

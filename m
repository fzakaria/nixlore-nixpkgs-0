From: "TheSunCat" <TheSunCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Sun, 28 Sep 2025 14:43:32 +0000
Message-ID: <428353.c3343609587@nixpkgs.nixlore.dev>
In-Reply-To: <428353@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-3343609587
X-GitHub-Login: TheSunCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I tried using it but after logging in with SDDM I get taken to this screen:
https://github.com/user-attachments/assets/f53350e4-0699-4a33-b0b0-f68a8f330f44

Here is the relevant journalctl:
```
Sep 28 14:25:54 nixos sddm-helper-start-wayland[986]: "[14:25:54.454] Loading module '/nix/store/cdscvxbn0g2hy6pl968az6y1la6zmx0f-weston-14.0.1/lib/weston/kiosk-shell.so'\n"
Sep 28 14:25:54 nixos sddm-greeter[991]: High-DPI autoscaling Enabled
Sep 28 14:25:54 nixos sddm-greeter[991]: Reading from "/nix/store/9i44iv9rqbxa4pv36wmwiskhv7r5r7i8-desktops/share/wayland-sessions/plasma-bigscreen-wayland.desktop"
Sep 28 14:25:54 nixos sddm-greeter[991]: Loading theme configuration from "qrc:/theme/theme.conf"
Sep 28 14:25:54 nixos sddm-greeter[991]: Connected to the daemon.
Sep 28 14:25:54 nixos sddm[817]: Message received from greeter: Connect
Sep 28 14:25:54 nixos sddm-greeter[991]: Loading qrc:/theme/Main.qml...
Sep 28 14:25:54 nixos sddm-greeter[991]: file:///nix/store/pbf1mm2vkbi8vq2jmgircjl3n0vq093g-sddm-unwrapped-0.21.0/lib/qt-5.15.17/qml/SddmComponents/LayoutBox.qml:35:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
Sep 28 14:25:54 nixos sddm-greeter[991]: qrc:/theme/Main.qml:41:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
Sep 28 14:25:54 nixos sddm-greeter[991]: Adding view for "Virtual-1" QRect(0,0 1280x800)
Sep 28 14:25:54 nixos sddm-greeter[991]: Wayland does not support QWindow::requestActivate()
Sep 28 14:25:54 nixos sddm-greeter[991]: Wayland does not support QWindow::requestActivate()
Sep 28 14:25:54 nixos sddm-greeter[991]: Message received from daemon: Capabilities
Sep 28 14:25:54 nixos sddm-greeter[991]: Message received from daemon: HostName
Sep 28 14:25:57 nixos sddm-helper-start-wayland[986]: "[14:25:57.783] [libseat/backend/logind.c:199] Could not switch session: Permission denied"
Sep 28 14:25:57 nixos sddm-helper-start-wayland[986]: "\n"
Sep 28 14:26:04 nixos systemd[1]: Stopping User Manager for UID 1000...
Sep 28 14:26:04 nixos systemd-logind[703]: Removed session 3.
Sep 28 14:26:04 nixos systemd[1]: user@1000.service: Deactivated successfully.
Sep 28 14:26:04 nixos systemd[1]: Stopped User Manager for UID 1000.
Sep 28 14:26:04 nixos systemd[1]: Stopping User Runtime Directory /run/user/1000...
Sep 28 14:26:04 nixos systemd[1]: run-user-1000.mount: Deactivated successfully.
Sep 28 14:26:04 nixos systemd[1]: user-runtime-dir@1000.service: Deactivated successfully.
Sep 28 14:26:04 nixos systemd[1]: Stopped User Runtime Directory /run/user/1000.
Sep 28 14:26:13 nixos login[819]: pam_unix(login:session): session opened for user alice(uid=1000) by LOGIN(uid=0)
Sep 28 14:26:13 nixos systemd[1]: Starting User Runtime Directory /run/user/1000...
Sep 28 14:26:13 nixos systemd-logind[703]: New session 4 of user alice.
Sep 28 14:26:13 nixos systemd[1]: Finished User Runtime Directory /run/user/1000.
Sep 28 14:26:13 nixos systemd[1]: Starting User Manager for UID 1000...
Sep 28 14:26:13 nixos (systemd)[1013]: pam_unix(systemd-user:session): session opened for user alice(uid=1000) by (uid=0)
Sep 28 14:26:13 nixos systemd-logind[703]: New session 5 of user alice.
Sep 28 14:26:13 nixos systemd[1]: Started User Manager for UID 1000.
Sep 28 14:26:13 nixos systemd[1]: Started Session 4 of User alice.
```
My VM: https://git.allpurposem.at/mat/bigscreen-waydroid-vm/src/commit/1006b40610380129b37572f1981db8084fd659c1

Am I missing something?

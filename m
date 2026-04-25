From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.sunshine: autoStart=true fires in GDM greeter session, causing double-start and silent crash on login
Date: Sat, 25 Apr 2026 20:30:03 +0000
Message-ID: <513458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513458
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

When using `services.sunshine` with `autoStart = true` on a system with GDM (GNOME Display Manager), Sunshine starts twice on every login — once in the GDM greeter's graphical session, and once in the real user's graphical session. Both instances die, leaving Sunshine not running after login.

## Root Cause

The NixOS module places the generated unit at `/etc/systemd/user/sunshine.service` with `WantedBy=graphical-session.target`. This path is system-wide, meaning it is activated for **every user** that reaches `graphical-session.target` — including GDM's internal `gdm-greeter` user (a separate UID), which runs its own Wayland compositor to render the login screen.

The sequence on a fresh boot:

1. GDM starts its greeter compositor as `gdm-greeter` (UID 60578), reaching `graphical-session.target`
2. Sunshine instance 1 (PID 2062) starts in the greeter session, successfully binds all ports including TCP 48010
3. The real user logs in (UID 1000), their session reaches `graphical-session.target`
4. Sunshine instance 2 (PID 3176) starts in the real session, fails to bind TCP 48010: `Fatal: Couldn't bind RTSP server to port [48010], Address already in use`
5. Instance 2 emits a shutdown event; instance 1 detects the Avahi name conflict and also shuts down: `Terminate handler called`
6. Both instances are dead — Sunshine is not running after login

## Journal Evidence
```
Apr 25 15:42:47 nixos (systemd)[1741]: pam_unix(systemd-user:session): session opened for user gdm-greeter(uid=60578) by (uid=0)
Apr 25 15:42:48 nixos systemd[1741]: Started Self-hosted game stream host for Moonlight.
Apr 25 15:43:09 nixos (systemd)[2750]: pam_unix(systemd-user:session): session opened for user shyam(uid=1000) by (uid=0)
Apr 25 15:43:10 nixos systemd[2750]: Started Self-hosted game stream host for Moonlight.
Apr 25 15:43:10 nixos sunshine[3176]: Fatal: Couldn't bind RTSP server to port [48010], Address already in use
Apr 25 15:43:11 nixos sunshine[2062]: Info: Terminate handler called
Apr 25 15:43:11 nixos sunshine[2062]: Info: Shutdown event detected, breaking main loop
```
## Environment

- NixOS: 26.05.20260418.b12141e (Yarara)
- Kernel: 7.0.0 (linuxPackages_latest)
- Display Manager: GDM (Wayland)
- Sunshine version: 2025.924.154138

## Minimal Reproducer
```nix
services.sunshine = {
  enable = true;
  autoStart = true;
  openFirewall = true;
};
```
With GDM as the display manager, this reproducibly causes a double-start on every login.

## Proposed Fix

The module should emit a `ConditionUser=` in the unit when `autoStart = true`. Using `ConditionUser = "!@system"` would exclude all system users (UID < 1000) generically without hardcoding a username, which is more robust than a per-user workaround.
```nix
# In nixos/modules/services/misc/sunshine.nix
systemd.user.services.sunshine = lib.mkIf cfg.autoStart {
  unitConfig.ConditionUser = "!@system";
};
```
## Workaround

Users can override the unit in their NixOS config until this is fixed:
```nix
systemd.user.services.sunshine = {
  unitConfig.ConditionUser = "<your-username>";
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513458

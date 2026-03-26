From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/plasma-login-manager: Sessions are not read/listed correctly
Date: Thu, 26 Mar 2026 20:59:35 +0000
Message-ID: <503852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503852
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

In the session selector within PLM, an incorrect selection of sessions is listed. 

`services.displayManager.plasma-login-manager.enable = true;` is set, but Plasma itself is not enabled. Nonetheless, both Plasma, and Plasma (Wayland) sessions are still listed. Attempting to log into those results in a crash. Enabling Plasma6 makes those two entries login just fine, however.

To make it even more strange, PLM lists my Niri and `Steam.desktop` sessions, but is not able to log into them.

PLM log attempting to log into niri:

```
mar 26 21:38:12 Citadel plasmalogin[36919]: Initializing...
mar 26 21:38:12 Citadel plasmalogin[36919]: Starting...
mar 26 21:38:12 Citadel plasmalogin[36919]: Logind interface found
mar 26 21:38:12 Citadel plasmalogin[36919]: Adding new display...
mar 26 21:38:12 Citadel plasmalogin[36919]: Using VT 1
mar 26 21:38:12 Citadel plasmalogin[36919]: Display server started.
mar 26 21:38:12 Citadel plasmalogin[36919]: Socket server starting...
mar 26 21:38:12 Citadel plasmalogin[36919]: Socket server started.
mar 26 21:38:12 Citadel plasmalogin[36919]: Greeter starting...
mar 26 21:38:12 Citadel plasmalogin-helper[36929]: [PAM] Starting...
mar 26 21:38:12 Citadel plasmalogin-helper[36929]: [PAM] Authenticating...
mar 26 21:38:12 Citadel plasmalogin-helper[36929]: [PAM] returning.
mar 26 21:38:12 Citadel plasmalogin-helper[36929]: pam_unix(plasmalogin-greeter:session): session opened for user plasmalogin(uid=989) by (uid=0)
mar 26 21:38:12 Citadel systemd-logind[1445]: New session 'c6' of user 'plasmalogin' with class 'greeter' and type 'wayland'.
mar 26 21:38:12 Citadel (systemd)[37043]: pam_unix(systemd-user:session): session opened for user plasmalogin(uid=989) by (uid=0)
mar 26 21:38:12 Citadel systemd-logind[1445]: New session '11' of user 'plasmalogin' with class 'manager-early' and type 'unspecified'.
mar 26 21:38:13 Citadel systemd[1]: Started Session c6 of User plasmalogin.
mar 26 21:38:13 Citadel plasmalogin-helper[36929]: Starting Wayland user session: "/nix/store/lz51krhbbpwki98f2n971r2mpiwab4cy-plasma-login-manager-6.6.3/share/plasmalogin/scripts/wayland-session" "/nix/store/lz51krhbbpwki98f2n971r2mpiwab4cy-plasma-login-manager-6.6.3/bin/startplasma-login-wayland"
mar 26 21:38:13 Citadel plasmalogin-helper[37252]: Jumping to VT 1
mar 26 21:38:13 Citadel plasmalogin-helper[37252]: VT mode didn't need to be fixed
mar 26 21:38:13 Citadel plasmalogin[36919]: Greeter session started successfully
mar 26 21:38:14 Citadel plasma-login-greeter[37866]: TRYING SOCKET "/tmp/plasmalogin--jFeziC"
mar 26 21:38:14 Citadel plasmalogin[36919]: Message received from greeter: Connect
mar 26 21:38:24 Citadel plasmalogin[36919]: Message received from greeter: Login
mar 26 21:38:24 Citadel plasmalogin[36919]: start auth user false ""
mar 26 21:38:24 Citadel plasmalogin[36919]: Invalid session ""
```

Attempting to dissect the chain so far:

```
❯ nix eval .#nixosConfigurations.Citadel.config.services.displayManager.sessionPackages
[ «derivation /nix/store/svfv3vvyl54pgpbp892498wwfpxpxn19-niri-unstable-2026-03-10-b07bde3.drv» «derivation /nix/store/wnvdjga83lx87xya796xyqqvwi9dysni-steam.desktop.drv» ]

❯ ls /run/current-system/sw/share/wayland-sessions/
ls: cannot access '/run/current-system/sw/share/wayland-sessions/': No such file or directory

❯ nix-store -q  /nix/store/svfv3vvyl54pgpbp892498wwfpxpxn19-niri-unstable-2026-03-10-b07bde3.drv
/nix/store/saka77f5k92h7ddxlkagysnjvg64f0pv-niri-unstable-2026-03-10-b07bde3-doc
/nix/store/yi1nvrmw0vr5jphzphrw0s43w760lpmq-niri-unstable-2026-03-10-b07bde3

❯ find /nix/store/yi1nvrmw0vr5jphzphrw0s43w760lpmq-niri-unstable-2026-03-10-b07bde3 -name '*.desktop'
/nix/store/yi1nvrmw0vr5jphzphrw0s43w760lpmq-niri-unstable-2026-03-10-b07bde3/share/wayland-sessions/niri.desktop

❯ cat /nix/store/yi1nvrmw0vr5jphzphrw0s43w760lpmq-niri-unstable-2026-03-10-b07bde3/share/wayland-sessions/niri.desktop
[Desktop Entry]
Name=Niri
Comment=A scrollable-tiling Wayland compositor
Exec=niri-session
Type=Application
DesktopNames=niri
```

Worth noting that it's not exclusive to Niri. I have tried rebuilding my system with other window managers, and the final result is exactly the same

### Steps to reproduce

`services.displayManager.plasma-login-manager.enable = true;`

Enable any non-Plasma session you like, for example `programs.niri.enable = true;` or `programs.sway.enable = true;`

### Expected behaviour

It's expected to login and not fail to login

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/dinckelman/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/dinckelman/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/dinckelman/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/dinckelman/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mh58z81w3jic0pla0j4yh5sq7ydc2kvy-lix-2.94.0/share`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503852

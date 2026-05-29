From: "jadeezomg" <jadeezomg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Fri, 29 May 2026 00:24:10 +0000
Message-ID: <523332.c4569391420@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4569391420
X-GitHub-Login: jadeezomg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same problem with niri + GDM + full GNOME enabled

Reproduced on my hardware, with `services.desktopManager.gnome.enable = true` (full GNOME installed as a fallback DE), niri as the primary session, NVIDIA (open) driver, GDM as the login manager.

- system: `x86_64-linux`
- NixOS 26.05 (Yarara), `gdm-50.0` (store path `gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0`, same as the OP)
- `services.displayManager.gdm.enable = true`, `services.desktopManager.gnome.enable = true`, `programs.niri.enable = true`

Same failure as reported:

```
gdm-wayland-session[4878]: Gdm: Running wayland session 
gdm-wayland-session[4878]: Gdm: could not start session: Failed to execute child process “gnome-session” (No such file or directory) 
gdm-wayland-session[4878]: Unable to run session 
gdm[4815]: Gdm: GdmDisplay: Greeter exited: 70 
gdm[4815]: Gdm: GdmDisplay: Session never registered, failing 
gdm[4815]: Gdm: GdmLocalDisplayFactory: maximum number of display failures reached. Giving up.
```

`GdmSessionWorker` logs the PAM environment it hands the greeter:

```
Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/…-gdm-50.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
```

From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Mon, 25 May 2026 00:13:09 +0000
Message-ID: <523332.c4530622608@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4530622608
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#521789 doesn't address this sadly. This is another issue. I don't think adding `pkgs.gnome-session` to `environment.systemPackages` is the best solution, I think there's something else causing a problem with the PATH not being propagated to the `gdm-wayland-session`, since that should already be set: https://github.com/NixOS/nixpkgs/blob/43fb1ea56ff94844bca19a5c198281c20d79ea0f/nixos/modules/services/display-managers/gdm.nix#L330

I don't think all the variables in our `display-manager.service` propagate down to all of this
```
             ├─user-60578.slice
             │ ├─session-c43.scope
             │ │ ├─4067 "gdm-session-worker [pam/gdm-launch-environment]"
             │ │ ├─4073 /nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session gnome-session
             │ │ └─4087 /nix/store/nszz5jrhjm3dv5wrsif529nhj7zvimmj-gnome-session-50.0/libexec/gnome-session-init-worker gnome-login
             │ └─user@60578.service
             │   ├─app.slice
             │   │ ├─app-gnome\x2dsession\x2dmanager.slice
             │   │ │ └─gnome-session-manager@gnome-login.service
             │   │ │   └─4108 /nix/store/a8avqfxd649rfgfpqldja6v38ljb8fj5-systemd-260.1/lib/systemd/systemd-executor --deserialize 44 --log-level info --log-target auto
             │   │ └─gnome-session-monitor.service
             │   │   └─4097 /nix/store/iiia4mwh60w157m5d40arv2pprdiqmf0-gnome-session-ctl-50.0/libexec/gnome-session-ctl --monitor
             │   ├─init.scope
             │   │ ├─3705 /nix/store/a8avqfxd649rfgfpqldja6v38ljb8fj5-systemd-260.1/lib/systemd/systemd --user
             │   │ └─3707 "(sd-pam)"
             │   └─session.slice
             │     └─dbus-broker.service
             │       ├─4080 /nix/store/rd51sxsjhq76vmh22ryphcv7k9va8j8n-dbus-broker-37/bin/dbus-broker-launch --scope user
             │       └─4083 dbus-broker --log 11 --controller 10 --machine-id 1cd6f41de02946e2ad61bbf82298ee60 --max-bytes 100000000000000 --max-fds 25000000000000 --max-matches 5000000000
```

and I can see some custom logic in the gdm-wayland-session functions as well: https://gitlab.gnome.org/GNOME/gdm/-/blob/main/daemon/gdm-wayland-session.c#L291-300

@nikamarisa's VM snippet works fine for me if I add `programs.sway.enable`, so there's something weird about niri as well.

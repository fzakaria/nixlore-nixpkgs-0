From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Fri, 20 Feb 2026 22:08:45 +0000
Message-ID: <492535.rc2835299812@nixpkgs.nixlore.dev>
In-Reply-To: <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev> <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#discussion_r2835299812
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
> @@ -12,7 +12,8 @@ lib.makeScope pkgs.newScope (
>    {
>      wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
>      wcm = callPackage ./wcm.nix { };
> -    wf-shell = callPackage ./wf-shell.nix { };
> +    wf-shell = callPackage ./wf-shell { };
> +    pixdecor = callPackage ./pixdecor.nix { };

This could cause some issue since  `wayfire-plugins-extra` also includes `pixdecor`.
Files from later plugins don't overwrite already existing ones, but there are no warning about conflicts during rebuilds (nix does log something when building `wayfire-wrapped`, but this is easily missed).

So this would use the newer pixdecor:
```nix
programs.wayfire = {
  enable = true;
  plugins = with pkgs.wayfirePlugins; [
    pixdecor
    wayfire-plugins-extra
  ];
};
```
But this one wouldn't:
```nix
programs.wayfire = {
  enable = true;
  plugins = with pkgs.wayfirePlugins; [
    wayfire-plugins-extra
    pixdecor
  ];
};
```

I'd prefer if we'd push for the open PR in wayfire-plugins-extra to be merged/updated: https://github.com/WayfireWM/wayfire-plugins-extra/pull/312

(Or patch the submodule to use a newer pixdecor version.)

I'm generally unsure about using an unstable Wayfire version in nixpkgs because this would mean dealing more with plugin conflicts (what if someone wants Wayfire from commit XY because it adds support for a useful Wayland protocol, but some plugins aren't compatible with the development version yet?)

From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Tue, 08 Dec 2026 19:55:55 +0000
Message-ID: <589626.rc4846830694@nixpkgs.nixlore.dev>
In-Reply-To: <589626.patch.466de99114a3@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev> <589626.patch.466de99114a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#discussion_r4846830694
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix

```suggestion
    tomlplusplus
    glib-networking
    gsettings-desktop-schemas
```
Below sourced from https://nixos.org/manual/nixpkgs/stable/#sec-language-gnome

> To allow software to use various virtual file systems, `gvfs` package can be also added. But that is usually an optional feature so we typically use `gvfs` from the system (e.g. installed globally using NixOS module).

^ This is why I don't include gvfs in the package, especially since it can conflict with a user-patched gvfs or gvfs from another channel(if a user decides to use that for some reason)
`dconf.lib` is also unnneeded since `wrapGappsHook4` adds that automatically, and the rest are autodetected as long as they're in `buildInputs`

Also, I remove `adwaita-icon-theme` as the documentation says that it's best to leave this to user preference:
> When an application uses icons, an icon theme should be available in XDG_DATA_DIRS during runtime.
> The package for the default, icon-less hicolor-icon-theme (should be propagated by every icon theme) contains a setup hook that will pick up icon themes from buildInputs and add their datadirs to XDG_ICON_DIRS environment variable (this is Nixpkgs specific, not actually a XDG standard variable).
> Unfortunately, relying on that  would mean every user has to download the theme included in the package expression no matter their preference. For that reason, we leave the installation of icon theme on the user.

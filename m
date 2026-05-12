From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Tue, 12 May 2026 18:24:32 +0000
Message-ID: <513691.rc3228817642@nixpkgs.nixlore.dev>
In-Reply-To: <513691.patch.59ac5638f006@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.patch.59ac5638f006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3228817642
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kio-extras-kf5/default.nix b/pkgs/kde/misc/kio-extras-kf5/default.nix
> @@ -3,6 +3,8 @@
>    fetchurl,
>    kio-extras,
>    cmake,
> +  pkg-config,
> +  extra-cmake-modules,

This [commit](b55208305dc143fe991c10444ca3d7cfa5a9adb7) caused kio-extras-kf5 to emit `$out/share/qlogging-categories6/kio-extras.categories` instead of `…categories5/…`, causing a buildEnv conflict warning when

```nix
services.desktopManager.plasma6 = {
  enable = true;
  enableQt5Integration = true;
};
```

From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprqt6engine: init at 0.1.0
Date: Mon, 06 Oct 2025 02:58:17 +0000
Message-ID: <437798.rc2404839175@nixpkgs.nixlore.dev>
In-Reply-To: <437798.patch.d704fc68be07@nixpkgs.nixlore.dev>
References: <437798@nixpkgs.nixlore.dev> <437798.patch.d704fc68be07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437798#discussion_r2404839175
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprqt6engine/package.nix b/pkgs/by-name/hy/hyprqt6engine/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/hyprwm/hyprqt6engine";
> +    description = "Qt6 theme provider for Hyprland";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "hyprqt6engine";

This is used for `getExe` for binaries, which this derivation doesn't provide. I only saw `.so` libs. 

```bash
tree result/
 result
└──  lib
    ├──  libhyprqt6engine-common.so
    └──  qt-6
        ├──  platformthemes
        │   └──  libhyprqt6engine.so
        └──  styles
            └──  libhypr-style.so
```

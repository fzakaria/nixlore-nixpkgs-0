From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprviz: init at 0.6.1
Date: Sat, 13 Sep 2025 09:39:12 +0000
Message-ID: <442448.rc2346247475@nixpkgs.nixlore.dev>
In-Reply-To: <442448.patch.b2bc74053fbf@nixpkgs.nixlore.dev>
References: <442448@nixpkgs.nixlore.dev> <442448.patch.b2bc74053fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442448#discussion_r2346247475
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprviz/package.nix b/pkgs/by-name/hy/hyprviz/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "GUI for configuring Hyprland";
> +    homepage = "https://github.com/timasoft/hyprviz";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ timasoft ];
> +    mainProgram = "hyprviz";
> +    platforms = lib.platforms.linux;

you don't seem to use `hyprland` anywhere in your code, but here's a usage for it
```suggestion
    platforms = hyprland.meta.platforms;
```

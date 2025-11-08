From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-arc-theme
Date: Sat, 08 Nov 2025 20:34:31 +0000
Message-ID: <459388.rc2507127496@nixpkgs.nixlore.dev>
In-Reply-To: <459388.patch.0a8ae0d55dd0@nixpkgs.nixlore.dev>
References: <459388@nixpkgs.nixlore.dev> <459388.patch.0a8ae0d55dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459388#discussion_r2507127496
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-arc-theme/package.nix b/pkgs/by-name/fc/fcitx5-arc-theme/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    meta = with lib; {
> +        description = "Fcitx5 theme based on Arc theme";
> +        homepage = "https://github.com/Kienyew/fcitx5-arc-theme";
> +        license = licenses.mit;
> +        maintainers = with maintainers; [ Che-0129 ];
> +        platforms = platforms.all;
> +    };

`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine

```suggestion
    meta = {
        description = "Fcitx5 theme based on Arc theme";
        homepage = "https://github.com/Kienyew/fcitx5-arc-theme";
        license = lib.licenses.mit;
        maintainers = with lib.maintainers; [ Che-0129 ];
        platforms = lib.platforms.all;
    };
```

From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kikoplay: 1.0.3 -> 2.0.0
Date: Sat, 15 Nov 2025 11:10:49 +0000
Message-ID: <452830.rc2529804584@nixpkgs.nixlore.dev>
In-Reply-To: <452830.patch.12957e2a4ef4@nixpkgs.nixlore.dev>
References: <452830@nixpkgs.nixlore.dev> <452830.patch.12957e2a4ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452830#discussion_r2529804584
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikoplay/package.nix b/pkgs/by-name/ki/kikoplay/package.nix
> @@ -3,95 +3,113 @@
> [...]
>      mainProgram = "KikoPlay";
>      maintainers = with lib.maintainers; [ xddxdd ];
>      description = "More than a Full-Featured Danmu Player";
>      homepage = "https://kikoplay.fun";
>      license = lib.licenses.gpl3Only;
>      # See https://github.com/NixOS/nixpkgs/pull/354929
> -    broken = stdenv.hostPlatform.isDarwin;
> +    broken = stdenv.isDarwin;

This should be explicit about if `hostPlatform` or `buildPlatform`

```suggestion
    broken = stdenv.hostPlatform.isDarwin;
```

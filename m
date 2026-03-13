From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Fri, 13 Mar 2026 21:51:48 +0000
Message-ID: <467775.rc2933937019@nixpkgs.nixlore.dev>
In-Reply-To: <467775.patch.37f4d3356794@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev> <467775.patch.37f4d3356794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#discussion_r2933937019
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -21,41 +22,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    meta = {
>      description = "CMake modules to build Gazebo projects";
>      homepage = "https://github.com/gazebosim/gz-cmake";
>      changelog = "https://github.com/gazebosim/gz-cmake/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.asl20;
> -    platforms = lib.platforms.unix;
> +    platforms = lib.platforms.unix ++ lib.platforms.windows;

```suggestion
    platforms = lib.platforms.unix;
```

Not unless you have proof this works on windows with nix. `lib.platforms.unix` includes the WSL.

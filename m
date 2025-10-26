From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty-graphics: 0.16.0 -> 0.16.1; add afh as maintainer
Date: Sun, 26 Oct 2025 03:22:17 +0000
Message-ID: <455603.rc2463175730@nixpkgs.nixlore.dev>
In-Reply-To: <455603.patch.41172b3f6718@nixpkgs.nixlore.dev>
References: <455603@nixpkgs.nixlore.dev> <455603.patch.41172b3f6718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455603#discussion_r2463175730
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
> @@ -44,7 +44,7 @@ let
>  in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "alacritty";
> -  version = if !withGraphics then "0.16.1" else "0.16.0-graphics";
> +  version = if !withGraphics then "0.16.1" else "0.16.1-graphics";

Does the update script even work I wonder?

If it doesn't, a solution like this could fix this.


```suggestion
  version = if !withGraphics then finalAttrs.mainVersion else "${finalAttrs.mainVersion}-graphics";
  mainVersion = "0.16.1";
```

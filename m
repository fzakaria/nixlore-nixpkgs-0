From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunvox: added desktop entry for application launchers
Date: Sun, 26 Oct 2025 09:34:23 +0000
Message-ID: <455561.rc2463517252@nixpkgs.nixlore.dev>
In-Reply-To: <455561.patch.52b867cd39f7@nixpkgs.nixlore.dev>
References: <455561@nixpkgs.nixlore.dev> <455561.patch.52b867cd39f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455561#discussion_r2463517252
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunvox/package.nix b/pkgs/by-name/su/sunvox/package.nix
> @@ -58,6 +60,21 @@ stdenv.mkDerivation (finalAttrs: {
>      libjack2
>    ];
>  
> +  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
> +    (makeDesktopItem {
> +      name = "sunvox";
> +      exec = "sunvox";

Note that there are multiple binaries to pick between different rendering backends, some of which are also only included on specific platforms like aarch64-linux.

Prolly fine to just start with the main one for now though.

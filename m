From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sink-rotate: update src and accept upstream versioning
Date: Sun, 14 Jun 2026 08:25:39 +0000
Message-ID: <520113.rc3409249250@nixpkgs.nixlore.dev>
In-Reply-To: <520113.rc3406217450@nixpkgs.nixlore.dev>
References: <520113@nixpkgs.nixlore.dev> <520113.rc3406217450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520113#discussion_r3409249250
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sink-rotate/package.nix b/pkgs/by-name/si/sink-rotate/package.nix
> @@ -5,22 +5,20 @@
> [...]
>  }:
> -let
> -  version = "2.3.0";
> -in
>  rustPlatform.buildRustPackage {
>    pname = "sink-rotate";
> -  inherit version;
> +  version = "0-unstable-2026-05-14";

It's a bit easier to keep using the latest release version, some system will consider this a downgrade otherwise (e.g., repology), but it's up to you.

If you want to stick with the `0` version then you need to add `--version-regex=(0-unstable-.*)` argument to `nix-update-script` so that the update bot doesn't try to restore the latest version.

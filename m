From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: build from source on aarch64-darwin
Date: Mon, 23 Feb 2026 18:35:17 +0000
Message-ID: <444056.rc2842440010@nixpkgs.nixlore.dev>
In-Reply-To: <444056.rc2842355120@nixpkgs.nixlore.dev>
References: <444056@nixpkgs.nixlore.dev> <444056.rc2842355120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444056#discussion_r2842440010
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -111,14 +127,29 @@ stdenv.mkDerivation rec {
> [...]
> +  # Code signing on version 1.9 is done as part of the build process, although
> +  # we need a patch because darwin.sigtool has a more limited set of arguments
> +  # than the modern macOS codesign utility.
> +  #
> +  # For the later versions, patching the same way doesn't seem to work, so we
> +  # re-sign in the postFixup.
> +  postFixup =
> +    lib.optionalString (lib.versionAtLeast version "1.10" && stdenv.hostPlatform.isDarwin)

Ah, okay, I saw that nixpkgs-ci requested my review and I lost control :sweat_smile:

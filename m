From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Tue, 07 Jul 2026 14:06:58 +0000
Message-ID: <533815.rc3537103174@nixpkgs.nixlore.dev>
In-Reply-To: <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3537103174
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nix-update-script,
> +}:
> +let
> +  # wild is only used on Linux tier-1 arches.
> +  hasWild =
> +    stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64);
> +  stdenv' = if hasWild then useWildLinker stdenv else stdenv;
> +  buildRustPackage = rustPlatform.buildRustPackage.override { stdenv = stdenv'; };

> In Nixpkgs, we consider the linker a property of the platform. Individual packages should not be using toolchains other than the ones that are part of the platform without a strong justification. In this case, the only justification appears to have been that upstream uses this linker. Just like we don't force every package whose upstream happens to use Clang in their own builds to build with Clang in Nixpkgs rather than the platform compiler, upstream's choice alone isn't grounds for overriding the platform linker here.

see https://github.com/NixOS/nixpkgs/pull/397041

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use finalAttrs.src for all immich derivations
Date: Tue, 11 Nov 2025 17:30:48 +0000
Message-ID: <460603.rc2515066697@nixpkgs.nixlore.dev>
In-Reply-To: <460603.rc2515016429@nixpkgs.nixlore.dev>
References: <460603@nixpkgs.nixlore.dev> <460603.rc2515016429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460603#discussion_r2515066697
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -104,181 +103,186 @@ let
> [...]
> +  #     Error: Input file has corrupt header: tiff2vips: samples_per_pixel not a whole number of bytes
> +  vips' = vips.overrideAttrs (prev: {
> +    mesonFlags = prev.mesonFlags ++ [ "-Dtiff=disabled" ];
> +  });
> +in
> +stdenv.mkDerivation (
> +  finalAttrs:
> +  let

You can leave it outside of passthru if you prefer but just as a normal attribute rather than in a let statement.

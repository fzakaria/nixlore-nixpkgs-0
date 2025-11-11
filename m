From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use finalAttrs.src for all immich derivations
Date: Tue, 11 Nov 2025 17:17:52 +0000
Message-ID: <460603.rc2515031763@nixpkgs.nixlore.dev>
In-Reply-To: <460603.rc2515016429@nixpkgs.nixlore.dev>
References: <460603@nixpkgs.nixlore.dev> <460603.rc2515016429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460603#discussion_r2515031763
X-GitHub-Login: dav-wolff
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

Well that was my suggestion because I think putting web inside of passthru isn't great for readability and you said both are fine. So do you want me to put it inside of passthru then?

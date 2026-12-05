From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eden: fix updateScript
Date: Sat, 05 Dec 2026 09:20:21 +0000
Message-ID: <594876.rc4810238923@nixpkgs.nixlore.dev>
In-Reply-To: <594876.rc4810097303@nixpkgs.nixlore.dev>
References: <594876@nixpkgs.nixlore.dev> <594876.rc4810097303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594876#discussion_r4810238923
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
> @@ -199,12 +199,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        set -eu -o pipefail
>  
> -      nix-update eden
> -      nix-update eden.nx_tzdb
> +      # upstream has stray tags like test-tag2
> +      nix-update eden --version-regex '^v([0-9.]+)$'
> +
> +      # tzdb_to_nx tags are DDMMYY dates, so use the version eden pins

Ah, that's irritating. @crueter would it be possible to use YYMMDD format for new tags to avoid that?

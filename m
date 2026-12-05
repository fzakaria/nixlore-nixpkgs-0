From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eden: fix updateScript
Date: Sat, 05 Dec 2026 09:11:54 +0000
Message-ID: <594876.rc4810212006@nixpkgs.nixlore.dev>
In-Reply-To: <594876.rc4810097303@nixpkgs.nixlore.dev>
References: <594876@nixpkgs.nixlore.dev> <594876.rc4810097303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594876#discussion_r4810212006
X-GitHub-Login: iedame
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

makes sense, if we can use newest it is easier than pinning, I changed to use newest. I had pinned it because the update bot would downgrade tzdb_to_nx due to its DDMMYY dates tag style, so 250725 sorts above 230326.

As for lichii, I can rebase if the init is merged first. I'd move the latest release lookup to tzdb_to_nx's own updateScript, so the update bot doesn't downgrade it, and keep the regex for eden.

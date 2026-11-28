From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcc: fix CVE-2026-116734
Date: Sat, 28 Nov 2026 19:08:11 +0000
Message-ID: <591898.rc4728429296@nixpkgs.nixlore.dev>
In-Reply-To: <591898.rc4728393358@nixpkgs.nixlore.dev>
References: <591898@nixpkgs.nixlore.dev> <591898.rc4728393358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591898#discussion_r4728429296
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatcc/package.nix b/pkgs/by-name/fl/flatcc/package.nix
> @@ -23,6 +24,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # CVE-2026-116734: the overflow guard in check_header was dead code.
> +  patches = [
> +    (fetchpatch {
> +      name = "CVE-2026-116734.patch";
> +      url = "https://github.com/dvidelabs/flatcc/commit/0df9c097a19badc8bd22d93af8fd47bd291e5d9f.patch";
> +      excludes = [ "CHANGELOG.md" ];
> +      hash = "sha256-xSKzWtcgmIl91IQ78Q8diIYAzvxrh3/AhELC5hgjxHA=";

Sorry I thought this matterd but apparently it does change the hash only for fetchpatch2.

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkinstall: 1.6.2 -> 1.8.3
Date: Wed, 07 Oct 2026 22:37:59 +0000
Message-ID: <571491.rc4212745270@nixpkgs.nixlore.dev>
In-Reply-To: <571491.rc4212601102@nixpkgs.nixlore.dev>
References: <571491@nixpkgs.nixlore.dev> <571491.rc4212601102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571491#discussion_r4212745270
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkinstall/package.nix b/pkgs/by-name/ch/checkinstall/package.nix
> @@ -74,14 +72,35 @@ stdenv.mkDerivation rec {
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    # The sandbox has no /var/tmp, which is where checkinstall puts its
> +    # scratch files by default.
> +    mkdir -p "$NIX_BUILD_TOP/ck-tmp"
> +    sed "s|^BASE_TMP_DIR=.*|BASE_TMP_DIR=$NIX_BUILD_TOP/ck-tmp|" \
> +      $out/lib/checkinstall/checkinstallrc-dist > "$NIX_BUILD_TOP/checkinstallrc"

Yeah, makes sense, accepted.

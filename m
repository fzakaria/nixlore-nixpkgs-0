From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: don't use `/tmp` as a temp directory
Date: Sat, 14 Feb 2026 06:01:38 +0000
Message-ID: <490281.rc2807084681@nixpkgs.nixlore.dev>
In-Reply-To: <490281.patch.f1f6a97bd01b@nixpkgs.nixlore.dev>
References: <490281@nixpkgs.nixlore.dev> <490281.patch.f1f6a97bd01b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490281#discussion_r2807084681
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -266,6 +266,11 @@ stdenv.mkDerivation (finalAttrs: {
>      export HOME=$TMP # The build fails if home is not set
>      setup_name=$(basename contrib/isabelle_setup*)
>  
> +    # Stop Isabelle trying to use `/tmp`.
> +    user_home="$(bin/isabelle getenv -b ISABELLE_HOME_USER)"
> +    mkdir -p "$user_home/etc"
> +    echo 'ISABELLE_TMP_PREFIX="$TMPDIR/isabelle"' > "$user_home/etc/settings"

The one nit I have is that `$TMPDIR` is used here, while `$TMP` is used above. Would like them to be the same, but this really is a very minor nit and won't stop it being merged.

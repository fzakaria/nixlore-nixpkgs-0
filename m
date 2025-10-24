From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdk: enable crypto support
Date: Fri, 24 Oct 2025 13:40:23 +0000
Message-ID: <455199.rc2460533020@nixpkgs.nixlore.dev>
In-Reply-To: <455199.patch.efa40191164b@nixpkgs.nixlore.dev>
References: <455199@nixpkgs.nixlore.dev> <455199.patch.efa40191164b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455199#discussion_r2460533020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spdk/package.nix b/pkgs/by-name/sp/spdk/package.nix
> @@ -106,6 +132,14 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      unset patchelf
>  
> +    # The rpaths of the vendored libisal.so.2 and libisal_crypto.so.2 are not correctly set
> +    for item in $out/lib/*.so* $out/bin/*; do
> +      if [ -f "$item" ] && [ ! -L "$item" ]; then
> +        patchelf --replace-needed libisal.so.2 $out/lib/libisal.so.2 "$item" 2>/dev/null || true
> +        patchelf --replace-needed libisal_crypto.so.2 $out/lib/libisal_crypto.so.2 "$item" 2>/dev/null || true

Are those expected to fail even though we have the checks?

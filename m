From: "yannhodiesne" <yannhodiesne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: 2608 -> 2612, fix updateScript
Date: Wed, 09 Dec 2026 11:10:23 +0000
Message-ID: <586798.rc4855545686@nixpkgs.nixlore.dev>
In-Reply-To: <586798.rc4846036942@nixpkgs.nixlore.dev>
References: <586798@nixpkgs.nixlore.dev> <586798.rc4846036942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586798#discussion_r4855545686
X-GitHub-Login: yannhodiesne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -266,7 +257,12 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    passthru = {
> -    updateScript = nix-update-script { };
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--version-regex"
> +        "^FEX-(\\d+)$"

good catch, I made it before the first point release and forgot to update it

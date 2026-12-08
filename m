From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: 2608 -> 2612, fix updateScript
Date: Tue, 08 Dec 2026 18:57:43 +0000
Message-ID: <586798.rc4846049145@nixpkgs.nixlore.dev>
In-Reply-To: <586798.rc4846036942@nixpkgs.nixlore.dev>
References: <586798@nixpkgs.nixlore.dev> <586798.rc4846036942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586798#discussion_r4846049145
X-GitHub-Login: iedame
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

The regex `"^FEX-(\\d+)$"` would skip point releases, like `FEX-2611.1`

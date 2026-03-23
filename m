From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 07:31:12 +0000
Message-ID: <502210.rc2973329963@nixpkgs.nixlore.dev>
In-Reply-To: <502210.patch.5b65ec4c62d8@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.patch.5b65ec4c62d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2973329963
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -166,7 +168,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    services.default = {
> +      imports = [
> +        # do what importApply does without duplicating tons of arguments
> +        (lib.setDefaultModuleLocation ./service.nix (callPackage ./service.nix { }))

Is this a good idea? replacing `importApply`?

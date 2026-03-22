From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Sun, 22 Mar 2026 17:33:29 +0000
Message-ID: <499612.rc2971813322@nixpkgs.nixlore.dev>
In-Reply-To: <499612.patch.8a181e033cd1@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev> <499612.patch.8a181e033cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#discussion_r2971813322
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -166,7 +167,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s ${jre} "$res_dir/runtime/jre"
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.stirling-pdf = nixosTests.stirling-pdf-desktop;

we can do a `tests = { inherit (nixosTests) stirling-pdf-desktop; };` here

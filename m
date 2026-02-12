From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglycin: fix patchVendorHook to support cross
Date: Thu, 12 Feb 2026 10:02:49 +0000
Message-ID: <489743.rc2797916906@nixpkgs.nixlore.dev>
In-Reply-To: <489743.patch.10e0d8baa43a@nixpkgs.nixlore.dev>
References: <489743@nixpkgs.nixlore.dev> <489743.patch.10e0d8baa43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489743#discussion_r2797916906
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
> @@ -139,9 +136,9 @@ stdenv.mkDerivation (finalAttrs: {
>          }
>          (
>            replaceVars ./patch-vendor-hook.sh {
> -            bwrap = "${bubblewrap}/bin/bwrap";
> -            jq = "${jq}/bin/jq";
> -            sponge = "${moreutils}/bin/sponge";
> +            bwrap = "${buildPackages.bubblewrap}/bin/bwrap";

Bubblewrap should be for target (the hook hardcodes its path), only sponge and jq are used at build time.

From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.23.0 -> 1.25.0
Date: Fri, 18 Sep 2026 08:53:51 +0000
Message-ID: <564210.rc4045256698@nixpkgs.nixlore.dev>
In-Reply-To: <564210.rc4043502110@nixpkgs.nixlore.dev>
References: <564210@nixpkgs.nixlore.dev> <564210.rc4043502110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564210#discussion_r4045256698
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
> @@ -163,6 +163,13 @@ buildNpmPackage (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru = {
> +    inherit mailspring-app;

If you mean moving `mailspring-app` from the `let` block to directly into the `passthru` block, its needed as dependency for building the mailspring derivation. 

https://github.com/nixos/nixpkgs/blob/b0b02e414c47ac1c4d31049c0352ea5ae7691437/pkgs/by-name/ma/mailspring/package.nix#L93-L94
 
Its probably simpler to keep it in the `let` block? We'd have to do some `finalAttrs.passthru.mailspring-app` instead of `mailspring-app` in the preConfigure phase.

I just added it to the `passthru` block to allow `nix-update` to update its hash.

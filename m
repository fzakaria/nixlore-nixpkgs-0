From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferron: 1.3.4 -> 1.3.5
Date: Sun, 03 Aug 2025 21:31:55 +0000
Message-ID: <430710.rc2250142833@nixpkgs.nixlore.dev>
In-Reply-To: <430710.patch.784ff588e072@nixpkgs.nixlore.dev>
References: <430710@nixpkgs.nixlore.dev> <430710.patch.784ff588e072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430710#discussion_r2250142833
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/ferron/package.nix b/pkgs/by-name/fe/ferron/package.nix
> @@ -41,14 +43,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    passthru = {
>      updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +    };

Is that really helpful as we already have `versionCheckHook`.

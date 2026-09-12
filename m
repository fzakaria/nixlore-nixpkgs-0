From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile: run checks in passthru
Date: Sat, 12 Sep 2026 22:01:13 +0000
Message-ID: <559192.rc3997785968@nixpkgs.nixlore.dev>
In-Reply-To: <559192.rc3997417865@nixpkgs.nixlore.dev>
References: <559192@nixpkgs.nixlore.dev> <559192.rc3997417865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559192#discussion_r3997785968
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -202,7 +205,12 @@ buildPythonPackage (finalAttrs: {
>    ];
>  
>    passthru = {
> -    tests.qtile = nixosTests.qtile;
> +    tests = {
> +      nixosTestSession = nixosTests.qtile;

bc it does not work: `finalAttrs.finalPackage` does not have `overridePythonAttrs`

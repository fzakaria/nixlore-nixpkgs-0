From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.arelle-release: rename from arelle, fix metadata check; python3Packages.arelle-headless: drop
Date: Wed, 11 Nov 2026 20:27:10 +0000
Message-ID: <586694.rc4542914628@nixpkgs.nixlore.dev>
In-Reply-To: <586694.patch.a312ad79dede@nixpkgs.nixlore.dev>
References: <586694@nixpkgs.nixlore.dev> <586694.patch.a312ad79dede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586694#discussion_r4542914628
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle-release/default.nix b/pkgs/development/python-modules/arelle-release/default.nix
> @@ -156,6 +159,12 @@ buildPythonPackage (finalAttrs: {
>      "tests/unit_tests/arelle/test_import.py"
>    ];
>  
> +  passthru = {
> +    tests = {
> +      build-headless = arelle.override { gui = false; };

Added this so we keep checking it in CI.

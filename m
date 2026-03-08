From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glitchtip: 5.2.1 -> 6.0.9 -> 6.1.4
Date: Sun, 08 Mar 2026 01:55:09 +0000
Message-ID: <497264.rc2901113493@nixpkgs.nixlore.dev>
In-Reply-To: <497264.rc2900865576@nixpkgs.nixlore.dev>
References: <497264@nixpkgs.nixlore.dev> <497264.rc2900865576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497264#discussion_r2901113493
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-organizations/default.nix b/pkgs/development/python-modules/django-organizations/default.nix
> @@ -41,6 +41,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "organizations" ];
>  
> +  disabledTests = lib.optionals (lib.versionAtLeast django.version "6.0") [
> +    "test_no_missing_migrations"
> +  ];

As a comment in the package, please.

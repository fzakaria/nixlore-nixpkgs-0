From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.word2number: fix build
Date: Tue, 19 Aug 2025 09:13:47 +0000
Message-ID: <434736.rc2284643569@nixpkgs.nixlore.dev>
In-Reply-To: <434736.patch.e13b04211c27@nixpkgs.nixlore.dev>
References: <434736@nixpkgs.nixlore.dev> <434736.patch.e13b04211c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434736#discussion_r2284643569
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/word2number/default.nix b/pkgs/development/python-modules/word2number/default.nix
> @@ -23,9 +24,11 @@ buildPythonPackage rec {
> [...]
> -  dependencies = [
> -    future
> -  ];
> +  dependencies = (
> +    lib.optionals (pythonOlder "3.13") [
> +      future
> +    ]
> +  );

Parentheses are unnecessary, otherwise, looks good!

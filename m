From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaraco-path: unbreak on darwin
Date: Sun, 22 Nov 2026 01:38:34 +0000
Message-ID: <585954.rc4655978140@nixpkgs.nixlore.dev>
In-Reply-To: <585954.patch.87561edd2f75@nixpkgs.nixlore.dev>
References: <585954@nixpkgs.nixlore.dev> <585954.patch.87561edd2f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585954#discussion_r4655978140
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
> @@ -21,16 +22,31 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools-scm ];
>  
> -  pythonImportsCheck = [ "jaraco.path" ];
> +  pythonImportsCheck = [
> +    "jaraco.path"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "Foundation" ];

Why do we test whether Foundation can be imported in *this* package?
If you're trying to make sure jaraco-path has all required libraries, shouldn't the unit tests cover that?

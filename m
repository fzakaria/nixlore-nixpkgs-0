From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: fix build
Date: Sat, 21 Mar 2026 00:46:52 +0000
Message-ID: <501673.rc2968547797@nixpkgs.nixlore.dev>
In-Reply-To: <501673.rc2967514592@nixpkgs.nixlore.dev>
References: <501673@nixpkgs.nixlore.dev> <501673.rc2967514592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501673#discussion_r2968547797
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etelemetry/default.nix b/pkgs/development/python-modules/etelemetry/default.nix
> @@ -37,11 +38,19 @@ buildPythonPackage rec {
>      "etelemetry.config"
>    ];
>  
> +  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Port conflict when building under nixpkgs-review

It's not the sandbox, it's that there's no network namespaces on Darwin. When nixpkgs-review builds two versions of the same python app simultaneously (say, 3.13 and 3.14), the second app fails to connect to its own services.

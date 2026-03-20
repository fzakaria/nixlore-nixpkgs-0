From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: fix build
Date: Fri, 20 Mar 2026 19:08:45 +0000
Message-ID: <501673.rc2967514592@nixpkgs.nixlore.dev>
In-Reply-To: <501673.patch.1d1cc185e0d3@nixpkgs.nixlore.dev>
References: <501673@nixpkgs.nixlore.dev> <501673.patch.1d1cc185e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501673#discussion_r2967514592
X-GitHub-Login: bcdarwin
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

nit: If known, it might be better to explain what specific setting (presumably `sandbox`) causes this rather than simply "nixpkgs-review"

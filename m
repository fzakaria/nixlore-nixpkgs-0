From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: 0.0.30 -> 0.0.35
Date: Tue, 24 Mar 2026 23:48:26 +0000
Message-ID: <502963.rc2984958605@nixpkgs.nixlore.dev>
In-Reply-To: <502963.rc2984950292@nixpkgs.nixlore.dev>
References: <502963@nixpkgs.nixlore.dev> <502963.rc2984950292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502963#discussion_r2984958605
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -81,51 +89,127 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } {
> [...]
> +    ];
>  
>    dependencies = [
>      numpy
>      torch
> +  ]
> +  ++ lib.optionals cudaSupport [
> +    pynvml

Maybe it's more an unofficial optional dependency, but it caused some tests to fail.

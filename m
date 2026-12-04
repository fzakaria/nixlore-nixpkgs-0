From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.21.0 -> 2.22.0
Date: Fri, 04 Dec 2026 13:49:14 +0000
Message-ID: <595805.rc4800651290@nixpkgs.nixlore.dev>
In-Reply-To: <595805.rc4779627394@nixpkgs.nixlore.dev>
References: <595805@nixpkgs.nixlore.dev> <595805.rc4779627394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595805#discussion_r4800651290
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/witnessme/package.nix b/pkgs/by-name/wi/witnessme/package.nix
> @@ -27,13 +27,23 @@ python3.pkgs.buildPythonApplication {
> [...]
>  
> -  build-system = with python3.pkgs; [
> +  build-system = with python3Packages; [
>      poetry-core
>    ];
>  
> -  dependencies = with python3.pkgs; [
> +  pythonRelaxDeps = true;

When upstream pins every single dependency to an exact version, it's more sustainable to relax them all at once.

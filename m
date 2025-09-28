From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 28 Sep 2025 02:16:32 +0000
Message-ID: <446807.rc2384434437@nixpkgs.nixlore.dev>
In-Reply-To: <446807.r3275241873@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.r3275241873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2384434437
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortls/package.nix b/pkgs/by-name/fo/fortls/package.nix
> @@ -1,13 +1,10 @@
> [...]
>    fetchFromGitHub,
> -  setuptools-scm,
> -  json5,
> -  packaging,
>  }:
>  
> -buildPythonApplication rec {
> +python3.pkgs.buildPythonApplication rec {

Please keep it as `python3Package.buildPythonApplication`. 

`python3.pkgs` does not splice properly. Please revert all of those changes as they are incorrect.

From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 05 Oct 2025 01:24:38 +0000
Message-ID: <446807.rc2404230016@nixpkgs.nixlore.dev>
In-Reply-To: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2404230016
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamback/package.nix b/pkgs/by-name/st/steamback/package.nix
> @@ -23,28 +14,29 @@ buildPythonApplication rec {
> [...]
> +  build-system = with python3Packages; [
>      setuptools-scm
>      wheel
>    ];
>  
> -  buildInputs = [
> +  buildInputs = with python3Packages; [
>      setuptools

This goes in `build-system` i believe

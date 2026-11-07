From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Sat, 07 Nov 2026 11:56:22 +0000
Message-ID: <582741.rc4501600509@nixpkgs.nixlore.dev>
In-Reply-To: <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4501600509
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -29,25 +26,27 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
>  
> -  pythonRelaxDeps = [
> -    "dill"
> +  nativeBuildInputs = [
> +    python3.pkgs.wheelUnpackHook
>    ];
>  
> -  pythonImportsCheck = [ "localstack" ];

What is the point of removing this? It should work with `wheel` packages too.

`pythonImportsCheck = [ "localstack_cli" ];` maybe

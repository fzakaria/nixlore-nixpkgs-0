From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: fix build with system libs
Date: Tue, 10 Nov 2026 17:59:09 +0000
Message-ID: <586257.rc4528553089@nixpkgs.nixlore.dev>
In-Reply-To: <586257.patch.e175d755c33a@nixpkgs.nixlore.dev>
References: <586257@nixpkgs.nixlore.dev> <586257.patch.e175d755c33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586257#discussion_r4528553089
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -486,7 +486,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    oniguruma
>      openssl
> +    pkgs.zstd

Unsure if there is a better way to get `zstd` instead of `python3Packages.zstd`.

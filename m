From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: fix build with system libs
Date: Mon, 16 Nov 2026 00:02:47 +0000
Message-ID: <586257.rc4580853262@nixpkgs.nixlore.dev>
In-Reply-To: <586257.rc4528553089@nixpkgs.nixlore.dev>
References: <586257@nixpkgs.nixlore.dev> <586257.rc4528553089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586257#discussion_r4580853262
X-GitHub-Login: pbsds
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

consider a `inherit (pkgs) zstd` in `pkgs/top-level/python-packages.nix`

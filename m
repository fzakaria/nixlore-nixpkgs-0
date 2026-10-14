From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findent: add riscv64-linux support
Date: Wed, 14 Oct 2026 08:09:10 +0000
Message-ID: <573897.rc4268292043@nixpkgs.nixlore.dev>
In-Reply-To: <573897.patch.283f75434e6c@nixpkgs.nixlore.dev>
References: <573897@nixpkgs.nixlore.dev> <573897.patch.283f75434e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573897#discussion_r4268292043
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
> @@ -13,6 +14,11 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-4tqLjAwZYbK8nc5MbKp5ytCSRdNjiL6h/ALE7B/YuZg=";
>    };
>  
> +  env = {
> +    CC_FOR_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
> +    CXX_FOR_BUILD = "${buildPackages.stdenv.cc}/bin/c++";

Maybe `depsBuildBuild = [ buildPackages.stdenv.cc ];` could help?

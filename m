From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: Fixes code generation to use generic arch, not native
Date: Sat, 21 Feb 2026 02:52:24 +0000
Message-ID: <491562.rc2835742123@nixpkgs.nixlore.dev>
In-Reply-To: <491562.patch.c0de9821ef1a@nixpkgs.nixlore.dev>
References: <491562@nixpkgs.nixlore.dev> <491562.patch.c0de9821ef1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491562#discussion_r2835742123
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
> @@ -99,6 +99,14 @@ stdenv.mkDerivation rec {
>          --replace-fail "https://github.com/google/googletest/releases/download/v$googletestRev/googletest-$googletestRev.tar.gz" "$NIX_BUILD_TOP/deps/googletest-$googletestRev.tar"
>    '';
>  
> +  env.arch =
> +    if stdenv.hostPlatform.parsed.cpu.name == "x86_64" then
> +      "x86-64"
> +    else if stdenv.hostPlatform.parsed.cpu.name == "aarch64" then

We can use `stdenv.hostPlatform.isAarch64` and `isx86_64` IIRC

From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: Fixes code generation to use generic arch, not native
Date: Sat, 21 Feb 2026 04:32:07 +0000
Message-ID: <491562.rc2835817087@nixpkgs.nixlore.dev>
In-Reply-To: <491562.rc2835763443@nixpkgs.nixlore.dev>
References: <491562@nixpkgs.nixlore.dev> <491562.rc2835763443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491562#discussion_r2835817087
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
> @@ -99,6 +99,17 @@ stdenv.mkDerivation rec {
> [...]
> +  # case.
> +  env.arch =
> +    if stdenv.hostPlatform.isx86_64 then
> +      "x86-64"
> +    else if stdenv.hostPlatform.isAarch64 then
> +      "armv8-a"
> +    else
> +      "native";

FYI - I'm working on integrating llvm's linker into ponyc in order to remove the gcc dependency.  I may ask for your help when I get that released in ponyc, because it will break the nixos build.

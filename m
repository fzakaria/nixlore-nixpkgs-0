From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Fri, 23 Oct 2026 18:25:35 +0000
Message-ID: <572291.rc4362937177@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4362937177
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fverb/package.nix b/pkgs/by-name/fv/fverb/package.nix
> @@ -37,6 +37,6 @@ stdenv.mkDerivation {
>      platforms = lib.platforms.unix;
>      # clang++: error: unsupported option '-mfpu=' for target 'arm64-apple-darwin'
>      # clang++: error: unsupported option '-mfloat-abi=' for target 'arm64-apple-darwin'
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
> +    broken = stdenv.hostPlatform.isDarwin;

Fails because `dpf/Makefile.base.mk` assumes a triple starting with `arm` is arm32. Builds if I add `"TARGET_PROCESSOR=${stdenv.hostPlatform.parsed.cpu.name}"` to `makeFlags`.

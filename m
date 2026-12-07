From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7/10.aotriton: add filtered log build log output
Date: Mon, 07 Dec 2026 15:43:31 +0000
Message-ID: <598716.rc4827815458@nixpkgs.nixlore.dev>
In-Reply-To: <598716.patch.f4d5842ea6c8@nixpkgs.nixlore.dev>
References: <598716@nixpkgs.nixlore.dev> <598716.patch.f4d5842ea6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598716#discussion_r4827815458
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/10/aotriton/default.nix b/pkgs/development/rocm-modules/10/aotriton/default.nix
> @@ -139,7 +139,9 @@ stdenv.mkDerivation (finalAttrs: {
>    # This builds+installs
>    installPhase = ''
>      runHook preInstall
> -    ninja install -j$NIX_BUILD_CORES
> +    # hydra's 64 MiB log limit workaround
> +    ninja -j$NIX_BUILD_CORES install
> +      | awk '/^\[[0-9]+\/[0-9]+\] / && ++n % 1000 { next } { print; fflush() }'

Used your expression @jys1670. It'll start printing at 999 because the build starts out with [0/2] ... as it's first message. That difference to my original isn't important as the rest is generally better.

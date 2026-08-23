From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Sun, 23 Aug 2026 18:27:30 +0000
Message-ID: <537338.rc3839257705@nixpkgs.nixlore.dev>
In-Reply-To: <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev> <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#discussion_r3839257705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -72,46 +100,69 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +  ++ lib.optionals metalSupport [ "LLAMA_METAL=1" ];
> +
> +  buildFlags = libraries;
> +
> +  # Upstream's macOS release contains a Metal-enabled default backend and a
> +  # separately rebuilt CPU-only fallback. Reusing the Metal object files for
> +  # the fallback would leave --failsafe dependent on Metal too.
> +  postBuild = lib.optionalString metalSupport ''

Maybe we should build that in a clean, mkDerivation?

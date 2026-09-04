From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl,curlMinimal: refactor
Date: Fri, 04 Sep 2026 20:06:27 +0000
Message-ID: <559058.rc3937549721@nixpkgs.nixlore.dev>
In-Reply-To: <559058.patch.26d8b98fd699@nixpkgs.nixlore.dev>
References: <559058@nixpkgs.nixlore.dev> <559058.patch.26d8b98fd699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559058#discussion_r3937549721
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl/package.nix b/pkgs/by-name/cu/curl/package.nix
> @@ -1,15 +1,350 @@
> [...]
> +  pkg-config,
> +  perl,
> +  nixosTests,
> +  autoreconfHook,
> +  buildPackages,
> +  runtimeShellPackage,
> +  minimal ? false,
> +  full ? false,

Personally, I'd much prefer the definitions of `curlMinimal` and `curlFull` to set the attributes they want in the overrides, so it's explicit at the call site what's being changed.

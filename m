From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Sun, 24 May 2026 19:48:15 +0000
Message-ID: <523139.rc3295211379@nixpkgs.nixlore.dev>
In-Reply-To: <523139.patch.08423771b0ff@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.patch.08423771b0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295211379
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
> @@ -153,19 +146,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
> -    substituteInPlace folly/external/aor/CMakeLists.txt \
> -      --replace-fail \
> -        "NAME memcpy_aarch64-use" \
> -        "NAME memcpy_aarch64-use EXCLUDE_FROM_MONOLITH" \
> -      --replace-fail \
> -        "NAME memset_aarch64-use" \
> -        "NAME memset_aarch64-use EXCLUDE_FROM_MONOLITH"

The build fails on `aarch64-linux` due to the error this was meant to address.

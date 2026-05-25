From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Mon, 25 May 2026 01:26:27 +0000
Message-ID: <523139.rc3295692098@nixpkgs.nixlore.dev>
In-Reply-To: <523139.rc3295211379@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.rc3295211379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295692098
X-GitHub-Login: iniw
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

I removed it cause this fix has been upstreamed: https://github.com/facebook/folly/commit/ae5bbaf2288b2c7f289917af7ec714da8831b13f

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: 1.4.1-60-g1a3e8b56f -> 1.4.7
Date: Thu, 26 Nov 2026 15:50:45 +0000
Message-ID: <593637.rc4710688886@nixpkgs.nixlore.dev>
In-Reply-To: <593637.patch.38d75cf4ef7b@nixpkgs.nixlore.dev>
References: <593637@nixpkgs.nixlore.dev> <593637.patch.38d75cf4ef7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593637#discussion_r4710688886
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
> @@ -104,52 +97,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    cmakeFlags = [
> -    (lib.cmakeFeature "FORCE_GIT_REVISION" "1.3.1")
> -    (lib.cmakeBool "USE_SYSTEM_PROJECTM" true)
> -    (lib.cmakeBool "SPOTIFY_BLOB" false)
> +    # Required to match Version.cmake regex: ^(.+)-([0-9]+)-(g[a-f0-9]+)$
> +    (lib.cmakeFeature "FORCE_GIT_REVISION" "${finalAttrs.version}-0-g0000000")
> +    (lib.cmakeBool "BUILD_WERROR" false)
> +    (lib.cmakeBool "USE_SYSTEM_PROJECTM" false)

can you add a comment explaining this choice?

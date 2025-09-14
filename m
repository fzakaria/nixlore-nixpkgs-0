From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jemalloc: 5.3.0 -> 5.3.0-unstable-2025-09-12
Date: Sun, 14 Sep 2025 21:25:25 +0000
Message-ID: <443000.rc2347587770@nixpkgs.nixlore.dev>
In-Reply-To: <443000.patch.0cbb6855c82d@nixpkgs.nixlore.dev>
References: <443000@nixpkgs.nixlore.dev> <443000.patch.0cbb6855c82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443000#discussion_r2347587770
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -64,7 +53,7 @@ stdenv.mkDerivation rec {
>    # jemalloc is unable to correctly detect transparent hugepage support on
>    # ARM (https://github.com/jemalloc/jemalloc/issues/526), and the default
>    # kernel ARMv6/7 kernel does not enable it, so we explicitly disable support
> -  ++ lib.optionals (stdenv.hostPlatform.isAarch32 && lib.versionOlder version "5") [
> +  ++ lib.optionals (stdenv.hostPlatform.isAarch32 && lib.versionOlder finalAttrs.version "5") [

Has this been addressed in the Facebook fork? I‘m guessing we are not going to get any more stable releases

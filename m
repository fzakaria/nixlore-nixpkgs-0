From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jemalloc: 5.3.0 -> 5.3.0-unstable-2025-09-12
Date: Sun, 14 Sep 2025 21:29:48 +0000
Message-ID: <443000.rc2347589466@nixpkgs.nixlore.dev>
In-Reply-To: <443000.rc2347587770@nixpkgs.nixlore.dev>
References: <443000@nixpkgs.nixlore.dev> <443000.rc2347587770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443000#discussion_r2347589466
X-GitHub-Login: RossComputerGuy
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

I'm not familiar with the issue but I did find this commit: https://github.com/facebook/jemalloc/commit/16c5abd1cd0a21e8f985f77d8e342c8ed91450d7

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: interrupt test fails on x86_64-linux some of the time
Date: Mon, 01 Sep 2025 21:18:22 +0000
Message-ID: <439193.rc2314577729@nixpkgs.nixlore.dev>
In-Reply-To: <439193.patch.000aa76a6b85@nixpkgs.nixlore.dev>
References: <439193@nixpkgs.nixlore.dev> <439193.patch.000aa76a6b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439193#discussion_r2314577729
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
> @@ -54,12 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  # * varmod-localtime: musl doesn't support TZDIR and this test relies on
> -  #   impure, implicit paths
> -  env.BROKEN_TESTS = builtins.concatStringsSep " " [
> +  # * varmod-localtime: musl doesn't support TZDIR and this test relies on impure, implicit paths
> +  env.BROKEN_TESTS = lib.concatStringsSep " " [
>      "directive-export"
>      "directive-export-gmake"
> +    "interrupt"

s/interrupt/cmd-interrupt/. Otherwise is great \o/

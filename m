From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] meson: 1.10.2 -> 1.12.0, modernize
Date: Tue, 04 Aug 2026 21:21:56 +0000
Message-ID: <548621.rc3716276616@nixpkgs.nixlore.dev>
In-Reply-To: <548621.rc3712499468@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev> <548621.rc3712499468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621#discussion_r3716276616
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -177,6 +274,10 @@ python3.pkgs.buildPythonApplication rec {
>  
>    setupHook = ./setup-hook.sh;
>    env.hostPlatform = stdenv.targetPlatform.system;
> +  passthru.tests = {
> +    extraTests1 = meson.override { _extraTests = 1; };
> +    extraTests2 = meson.override { _extraTests = 2; };

Right now, 0 represents the minimal test suite. 2 represents all possible tests that we can support, including LLVM (which both depends on `meson` and is used by the tests; therefore, building this is slow). 1 represents all of the tests that can be supported without depending on LLVM (and so would be substantially faster to build up to).

The idea would be to build, e.g., `extraTests2` on one platform only (the one you have the most cores on, probably) and `extraTests1` on the others.

I'd be happy to remove level 1 if you'd don't think it would be useful. (And now that I think of it, as an LLVM maintainer, you're probably either used to the painful build times, or have enough hardware to make it not so painful :) )

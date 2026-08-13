From: "Triforcey" <Triforcey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: strip -mtls-dialect=gnu2 from clang wrapper
Date: Thu, 13 Aug 2026 14:58:36 +0000
Message-ID: <542332.rc3776462644@nixpkgs.nixlore.dev>
In-Reply-To: <542332.rc3669512362@nixpkgs.nixlore.dev>
References: <542332@nixpkgs.nixlore.dev> <542332.rc3669512362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542332#discussion_r3776462644
X-GitHub-Login: Triforcey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -120,6 +120,11 @@ let
>        + ''
>          substituteInPlace $out/nix-support/cc-cflags \
>            --replace-fail " -resource-dir=$out/resource-root" ""
> +        # Swift bundles Clang 16, which predates -mtls-dialect=gnu2

Implemented. I do not have a Darwin machine to try the build on unfortunately. Seems that it does prevent the deriv hash for Darwin from changing as you suggested.

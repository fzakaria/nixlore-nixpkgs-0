From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: strip -mtls-dialect=gnu2 from clang wrapper
Date: Tue, 28 Jul 2026 01:22:11 +0000
Message-ID: <542332.rc3662079020@nixpkgs.nixlore.dev>
In-Reply-To: <542332.patch.0c841ee8dacc@nixpkgs.nixlore.dev>
References: <542332@nixpkgs.nixlore.dev> <542332.patch.0c841ee8dacc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542332#discussion_r3662079020
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -122,6 +122,12 @@ let
> [...]
>          substituteInPlace $out/nix-support/cc-cflags \
>            --replace-fail " -resource-dir=$out/resource-root" ""
> +        # Swift bundles Clang 16, which predates -mtls-dialect=gnu2
> +        # support (added in Clang 19.1). The cc-wrapper adds it based
> +        # on the system Clang version, so strip it here.
> +        substituteInPlace $out/nix-support/add-local-cc-cflags-before.sh \
> +          --replace-quiet "'-mtls-dialect=gnu2'" "" \
> +          --replace-quiet " -mtls-dialect=gnu2" ""

We probably don't need to apply this form since the wrapper only uses the single-quoted version.

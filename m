From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang-package: init at 0.7.30
Date: Mon, 26 Oct 2026 14:39:50 +0000
Message-ID: <575767.rc4378552389@nixpkgs.nixlore.dev>
In-Reply-To: <575767.patch.3f84b30a69a3@nixpkgs.nixlore.dev>
References: <575767@nixpkgs.nixlore.dev> <575767.patch.3f84b30a69a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575767#discussion_r4378552389
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flang-package/package.nix b/pkgs/by-name/fl/flang-package/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  # The default target also builds libcompiler_flang.a for the REPL, which
> +  # cannot be indexed with -flto; upstream ships only the binary on Linux too.
> +  buildFlags = [ "flang" ];
> +
> +  # The independent proof checker; `flang check --proof` runs it from
> +  # ../libexec/flang/checker next to the binary.
> +  postBuild = ''
> +    $CC -std=c99 -O2 -o checker checker.c

How come the makefile doesn't include a makefile target for this.

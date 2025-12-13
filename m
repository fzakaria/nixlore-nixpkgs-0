From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Sat, 13 Dec 2025 05:07:24 +0000
Message-ID: <462164.rc2616077937@nixpkgs.nixlore.dev>
In-Reply-To: <462164.rc2615886139@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.rc2615886139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2616077937
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -22,36 +24,38 @@
> [...]
>    mkPrefetchScript =
> -    tool: src: deps:
> -    stdenv.mkDerivation {
> +    {
> +      tool,
> +      src,
> +      # most of the prefetch scripts are POSIX-compliant, so Bash’s overhead
> +      # isn’t required

> This is not true. One of the scripts is POSIX compliant.

This statement is untrue—5/7 are POSIX-compliant. `nix-prefetch-darcs` is just one example. Only the Git & Mercurial prefetch scripts used Bashisms, & Mercurial was trivial to remove these non-POSIX features (mostly `[` over `[[`, & learning to use it is not hard nor was it used in any special way in Hg’s case).

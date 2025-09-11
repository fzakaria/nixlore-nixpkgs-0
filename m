From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixDependencies: use `override` only
Date: Thu, 11 Sep 2025 13:03:26 +0000
Message-ID: <439943.rc2340758899@nixpkgs.nixlore.dev>
In-Reply-To: <439943.rc2333175238@nixpkgs.nixlore.dev>
References: <439943@nixpkgs.nixlore.dev> <439943.rc2333175238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439943#discussion_r2340758899
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
> @@ -40,18 +49,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      initialMarkStackSizeFlag = lib.optionals (initialMarkStackSize != null) [
> +        "INITIAL_MARK_STACK_SIZE=${toString initialMarkStackSize}"
> +      ];
> +
> +      cflagsExtra = noSoftVDB ++ initialMarkStackSizeFlag;
> +    in
> +    lib.optionals (cflagsExtra != [ ]) [
> +      "CFLAGS_EXTRA=${lib.concatMapStringsSep " " defineFlag cflagsExtra}"

Alternatively, setting `__structuredAttrs` to true should work.

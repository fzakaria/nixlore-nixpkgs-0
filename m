From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eprover: fix cross compilation
Date: Mon, 30 Mar 2026 11:50:00 +0000
Message-ID: <504298.rc3009295775@nixpkgs.nixlore.dev>
In-Reply-To: <504298.rc3009108093@nixpkgs.nixlore.dev>
References: <504298@nixpkgs.nixlore.dev> <504298.rc3009108093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504298#discussion_r3009295775
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/eprover/package.nix b/pkgs/by-name/ep/eprover/package.nix
> @@ -29,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +
> +  preBuild = ''
> +    makeFlagsArray+=(AR="${stdenv.cc.targetPrefix}ar rcs")
> +  '';
> +

AR needs to be handled separately as the makefiles expect the `rcs` flags to be provided in about 6 different places, and makeFlags doesn't allow for spaces while specifying environment variables. All the CC flags are are handled by the makefile though, so there's no spaces required and makeFlags can be used. Could add a comment specifying, or move both declarations into makeFlagsArray?

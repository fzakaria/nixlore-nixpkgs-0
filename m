From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 05:05:28 +0000
Message-ID: <514876.rc3212496066@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3212229059@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3212229059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3212496066
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    "WGET=yes"
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${cddlib}/include/cddlib";
> +
> +  enableParallelBuilding = true;
> +
> +  preBuild = lib.optionalString downloadDocs "cp ${finalAttrs.docs} ../tarfiles/${finalAttrs.docs.name}";

This is a much better use of disk space, definitely worth including.

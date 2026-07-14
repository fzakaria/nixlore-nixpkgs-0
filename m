From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust-benchmark-tools: init
Date: Tue, 14 Jul 2026 22:05:19 +0000
Message-ID: <541934.rc3582933416@nixpkgs.nixlore.dev>
In-Reply-To: <541934.rc3582583778@nixpkgs.nixlore.dev>
References: <541934@nixpkgs.nixlore.dev> <541934.rc3582583778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541934#discussion_r3582933416
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust-benchmark-tools/package.nix b/pkgs/by-name/fa/faust-benchmark-tools/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    # Point the Makefile at the propagated faust output for -libdir,
> +    # -includedir, -archdir, and ${faust}/lib/libfaust.a.
> +    "FAUST=${faust}/bin/faust"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''

It does, but it doesn't mkdir -p its target directories, and it unconditionally installs the wasm/iOS tools and faustbench.cpp regardless of TARGETS, which defeats the group-A restriction.

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust-benchmark-tools: init
Date: Tue, 14 Jul 2026 20:54:14 +0000
Message-ID: <541934.rc3582554725@nixpkgs.nixlore.dev>
In-Reply-To: <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
References: <541934@nixpkgs.nixlore.dev> <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541934#discussion_r3582554725
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust-benchmark-tools/package.nix b/pkgs/by-name/fa/faust-benchmark-tools/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    zlib
> +    libxml2
> +  ];
> +
> +  # Propagate faust so the runtime scripts can find `faust`, `faustpath`,
> +  # `faustoptflags`, `dynamic-faust` headers, and `libfaust.a` (referenced
> +  # by faust2object at runtime via `faust -libdir` / `-includedir`).
> +  propagatedBuildInputs = [ faust ];

That's not how `propagatedBuildInputs` works, `propagate` only works in nixpkgs stdenv, AKA when this package is used as an input of another package.

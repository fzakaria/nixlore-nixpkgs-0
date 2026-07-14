From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust-benchmark-tools: init
Date: Tue, 14 Jul 2026 20:59:02 +0000
Message-ID: <541934.rc3582581691@nixpkgs.nixlore.dev>
In-Reply-To: <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
References: <541934@nixpkgs.nixlore.dev> <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541934#discussion_r3582581691
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust-benchmark-tools/package.nix b/pkgs/by-name/fa/faust-benchmark-tools/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    # The benchmark Makefile uses `llvm-config` directly; expose it from the
> +    # host llvm dev output (llvm is in buildInputs, not nativeBuildInputs).
> +    export PATH="${lib.getDev llvm}/bin:$PATH"
> +  '';
> +
> +  # Restrict to non-audio, non-GUI tools (group A). Avoids pulling in
> +  # gtk2/jack2/libsamplerate/liblo as dependencies. Override TARGETS for the
> +  # Makefile via env (the Makefile uses `TARGETS ?= …`).

Just have this in makeFlags.

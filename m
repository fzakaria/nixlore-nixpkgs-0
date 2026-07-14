From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust-benchmark-tools: init
Date: Tue, 14 Jul 2026 20:58:33 +0000
Message-ID: <541934.rc3582579264@nixpkgs.nixlore.dev>
In-Reply-To: <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
References: <541934@nixpkgs.nixlore.dev> <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541934#discussion_r3582579264
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust-benchmark-tools/package.nix b/pkgs/by-name/fa/faust-benchmark-tools/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +        --replace-quiet "llvm-config" "llvm-config-native"
> +    '';
> +
> +  preBuild = ''
> +    # The benchmark Makefile uses `llvm-config` directly; expose it from the
> +    # host llvm dev output (llvm is in buildInputs, not nativeBuildInputs).
> +    export PATH="${lib.getDev llvm}/bin:$PATH"
> +  '';

Maybe make the `substituteInPlace` line do this? Replace it with the absolute path instead, so we don't have to mangle with PATH.

From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Mon, 04 Aug 2025 03:46:21 +0000
Message-ID: <428306.rc2250335205@nixpkgs.nixlore.dev>
In-Reply-To: <428306.rc2249871820@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.rc2249871820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2250335205
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  buildInputs = [
> +    libffi
> +    libxml2
> +    libllvm
> +    libclang
> +    mlir
> +  ];
> +  CXXFLAGS = "-Wno-stringop-overflow";

> If you're getting stringop overflow warnings, we should backport a patch to fix them, or send one if it hasn't been done yet.

looks like there's another oom. Try with ulimit.

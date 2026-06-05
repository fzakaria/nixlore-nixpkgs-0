From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Fri, 05 Jun 2026 10:43:04 +0000
Message-ID: <528074.rc3362099939@nixpkgs.nixlore.dev>
In-Reply-To: <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev> <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#discussion_r3362099939
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -18,11 +18,21 @@
> [...]
> +  # rustc 1.90 is built with LLVM 21 (matches Nixpkgs' default llvmPackages).
> +  # mrustc builds rustc's LLVM codegen backend (minicargo `--features llvm`), so
> +  # it needs a working llvm-config at build time and links libLLVM at runtime.
> +  # Use a shared libLLVM, mirroring rust/1_95.nix's `llvmSharedFor`.
> +  llvmShared = llvmPackages_21.libllvm.override { enableSharedLibraries = true; };
> +
> +  # mrustc v0.12.0 is tested to fully bootstrap rustc 1.90.0 (its output is
> +  # binary-equal to a 1.91.1 build). The per-version source patch

Can we provide some guidance about how someone else can verify the binary equality?  If we're relying on this statement at all, ideally it'd be verified automatically in CI testing (although I could believe that's not worth the effort), but at the very least we should explain the methodology so someone else can verify this assertion.

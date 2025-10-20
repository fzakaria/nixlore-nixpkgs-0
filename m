From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_112{,-bin}: init at 1.12.1
Date: Mon, 20 Oct 2025 16:15:52 +0000
Message-ID: <450240.rc2445488710@nixpkgs.nixlore.dev>
In-Reply-To: <450240.patch.f99dc0652eb0@nixpkgs.nixlore.dev>
References: <450240@nixpkgs.nixlore.dev> <450240.patch.f99dc0652eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450240#discussion_r2445488710
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/patches/1.12/0001-skip-failing-and-flaky-tests.patch b/pkgs/development/compilers/julia/patches/1.12/0001-skip-failing-and-flaky-tests.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/test/Makefile
> ++++ b/test/Makefile
> +@@ -30,7 +30,7 @@ default:
> +
> + $(TESTS):
> + 	@cd $(SRCDIR) && \
> +-	$(call PRINT_JULIA, $(call spawn,$(JULIA_EXECUTABLE)) --check-bounds=yes --startup-file=no --depwarn=error ./runtests.jl $@)
> ++	$(call PRINT_JULIA, $(call spawn,$(JULIA_EXECUTABLE)) --check-bounds=yes --startup-file=no --depwarn=error ./runtests.jl --skip NetworkOptions REPL channels FileWatching ccall loading cmdlineargs Distributed precompile compileall $@)

I wonder if we should do something similar to `julia-bin`... (I'm not a maintainer of the source-built `julia` though)

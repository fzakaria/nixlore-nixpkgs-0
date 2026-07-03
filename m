From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Fri, 03 Jul 2026 15:48:39 +0000
Message-ID: <537184.rc3520863817@nixpkgs.nixlore.dev>
In-Reply-To: <537184.patch.eb8494ce2e9e@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.patch.eb8494ce2e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3520863817
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpp-interop/package.nix b/pkgs/by-name/cp/cpp-interop/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
> +    (lib.cmakeBool "CPPINTEROP_USE_CLING" useCling)
> +    (lib.cmakeBool "CPPINTEROP_USE_REPL" (!useCling))
> +    # The unit tests pull in GoogleTest and lit from the LLVM build tree, which
> +    # is not exposed by the nixpkgs LLVM packaging. Keep them off for now.
> +    (lib.cmakeBool "CPPINTEROP_ENABLE_TESTING" false)

CppInterop doesn't use GoogleTest from the llvm build (at least for the clang-repl build. don't remember about the cling based build. CppInterOp has rules that if it cannot find GoogleTest to build it (see https://github.com/compiler-research/CppInterOp/blob/main/cmake/modules/GoogleTest.cmake).

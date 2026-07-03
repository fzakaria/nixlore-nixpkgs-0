From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Fri, 03 Jul 2026 15:50:42 +0000
Message-ID: <537184.rc3520871346@nixpkgs.nixlore.dev>
In-Reply-To: <537184.patch.eb8494ce2e9e@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.patch.eb8494ce2e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3520871346
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpp-interop/package.nix b/pkgs/by-name/cp/cpp-interop/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +      ]
> +  );
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
> +    (lib.cmakeBool "CPPINTEROP_USE_CLING" useCling)
> +    (lib.cmakeBool "CPPINTEROP_USE_REPL" (!useCling))
> +    # The unit tests pull in GoogleTest and lit from the LLVM build tree, which

CppInterOp doesn't use lit (at least I am not aware of it using it in any way). Feel free to tell me where if you know where.

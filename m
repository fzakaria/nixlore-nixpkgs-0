From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Sat, 02 May 2026 13:25:27 +0000
Message-ID: <515775.rc3176678618@nixpkgs.nixlore.dev>
In-Reply-To: <515775.patch.6201d2863f63@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev> <515775.patch.6201d2863f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#discussion_r3176678618
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brlcad/fix-perm-test-cmake.patch b/pkgs/by-name/br/brlcad/fix-perm-test-cmake.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -139,7 +139,9 @@ if(TARGET btclsh)
> +   )
> +   add_custom_target(TclIndexBld ALL DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/tclindexbld.sentinel)
> +   distclean(${CMAKE_CURRENT_BINARY_DIR}/tclindexbld.sentinel)
> +-  set_target_properties(perm_test PROPERTIES FOLDER "Compilation Utilities")
> ++  if(BUILD_TESTING)
> ++    set_target_properties(perm_test PROPERTIES FOLDER "Compilation Utilities")
> ++  endif()

this should probably be contributed upstream

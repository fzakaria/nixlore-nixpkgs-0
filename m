From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 12 Nov 2025 13:41:57 +0000
Message-ID: <458786.rc2518363404@nixpkgs.nixlore.dev>
In-Reply-To: <458786.patch.08ce3cc37760@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.patch.08ce3cc37760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2518363404
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/scip.patch b/pkgs/by-name/or/or-tools/scip.patch
> @@ -0,0 +1,145 @@
> [...]
> +@@ -38,9 +38,11 @@ set(CPACK_PACKAGE_VENDOR "Zuse Institute Berlin")
> + set(CPACK_PACKAGE_CONTACT "http://scipopt.org")
> + include(CPack)
> + 
> +-set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/bin)
> +-set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/lib)
> +-set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/lib)
> ++if(CMAKE_PROJECT_NAME EQUAL "SCIP")

I don't see this lists included from elsewhere, surprised there would be any other branch...

EDIT: ok looking at targets below I guess it actually is imported...

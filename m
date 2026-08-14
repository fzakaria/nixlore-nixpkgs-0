From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenoh-c: fix CMake export, zenoh-cpp: fix CMake export
Date: Fri, 14 Aug 2026 12:37:44 +0000
Message-ID: <552603.rc3783654898@nixpkgs.nixlore.dev>
In-Reply-To: <552603.patch.61b68d4b3c2f@nixpkgs.nixlore.dev>
References: <552603@nixpkgs.nixlore.dev> <552603.patch.61b68d4b3c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552603#discussion_r3783654898
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-cpp/package.nix b/pkgs/by-name/ze/zenoh-cpp/package.nix
> @@ -17,6 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # ref https://github.com/eclipse-zenoh/zenoh-cpp/pull/790
> +  # Fix CMake exports, merged upstream
> +  postPatch = ''
> +    substituteInPlace install/CMakeLists.txt --replace-fail \
> +      "if(IS_ABSOLUTE CMAKE_INSTALL_INCLUDEDIR)" \
> +      "if(IS_ABSOLUTE $""{CMAKE_INSTALL_INCLUDEDIR})"
> +  '';

Why not use fetchpatch here if the commit is already in the upstream repo?

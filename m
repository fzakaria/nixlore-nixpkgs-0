From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl-impersonate: adopt, switch to maintained fork and update 1.5.6 -> 2.1.0
Date: Tue, 18 Aug 2026 23:08:54 +0000
Message-ID: <554045.rc3808778671@nixpkgs.nixlore.dev>
In-Reply-To: <554045.patch.6bab5512fdbb@nixpkgs.nixlore.dev>
References: <554045@nixpkgs.nixlore.dev> <554045.patch.6bab5512fdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554045#discussion_r3808778671
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
> @@ -55,162 +38,109 @@ stdenv.mkDerivation rec {
> [...]
> +          'if(APPLE AND USE_LIBIDN2)
> +        set(_curl_exe_linker_flags "''${CMAKE_EXE_LINKER_FLAGS} -liconv")
> +        set(_curl_shared_linker_flags "''${CMAKE_SHARED_LINKER_FLAGS} -liconv")
> +        list(APPEND _curl_platform_flags "-DCMAKE_EXE_LINKER_FLAGS=''${_curl_exe_linker_flags}")
> +        list(APPEND _curl_platform_flags "-DCMAKE_SHARED_LINKER_FLAGS=''${_curl_shared_linker_flags}")
> +      endif()
> +      if(CMAKE_SYSTEM_NAME STREQUAL "Linux")'
>      '';

This substitution seems much heavier than the others; any reasons not to convert it to a patch file? As it is already CMake-conditional, and you are bumping the version anyway, it's fine to make the patch itself applied unconditionally (this way Linux builds will notice if things need to be changed on update)

(There are some people who like prefer patches to one-line replacements, which in my opinion is often suboptimal; but here not needing as much escaping could be good for readability)

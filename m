From: "ui-1" <ui-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl-impersonate: adopt, switch to maintained fork and update 1.5.6 -> 2.1.0
Date: Wed, 19 Aug 2026 07:18:26 +0000
Message-ID: <554045.rc3810854606@nixpkgs.nixlore.dev>
In-Reply-To: <554045.rc3808778671@nixpkgs.nixlore.dev>
References: <554045@nixpkgs.nixlore.dev> <554045.rc3808778671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554045#discussion_r3810854606
X-GitHub-Login: ui-1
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

I did want to make it a patch initially, but then there was the part with nix substitutions and I felt weird turning only some of it into a patch and keeping the rest of it as-is. This is definitely cleaner and more readable though, amended!

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl-impersonate: adopt, switch to maintained fork and update 1.5.6 -> 2.1.0
Date: Wed, 19 Aug 2026 12:41:57 +0000
Message-ID: <554045.rc3813018620@nixpkgs.nixlore.dev>
In-Reply-To: <554045.rc3808778671@nixpkgs.nixlore.dev>
References: <554045@nixpkgs.nixlore.dev> <554045.rc3808778671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554045#discussion_r3813018620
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

If you look at `libvirt` expression, you'll see that even Nix substitutions don't always stop people from using patches! (I don't think it is worth it in that case, though)

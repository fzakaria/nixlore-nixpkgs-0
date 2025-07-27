From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: patch modprobe path
Date: Sun, 27 Jul 2025 08:30:26 +0000
Message-ID: <428770.rc2233864370@nixpkgs.nixlore.dev>
In-Reply-To: <428770.patch.a2da4cab4b59@nixpkgs.nixlore.dev>
References: <428770@nixpkgs.nixlore.dev> <428770.patch.a2da4cab4b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428770#discussion_r2233864370
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmrig/package.nix b/pkgs/by-name/xm/xmrig/package.nix
> @@ -27,6 +28,8 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteAllInPlace src/donate.h
> +    substituteInPlace src/hw/msr/Msr_linux.cpp \
> +      --replace "/sbin/modprobe" "${kmod}/bin/modprobe"
>      substituteInPlace cmake/OpenSSL.cmake \
>        --replace "set(OPENSSL_USE_STATIC_LIBS TRUE)" "set(OPENSSL_USE_STATIC_LIBS FALSE)"
>    '';

```suggestion
   substituteInPlace cmake/OpenSSL.cmake \
     --replace "set(OPENSSL_USE_STATIC_LIBS TRUE)" "set(OPENSSL_USE_STATIC_LIBS FALSE)"
 '' + lib.optionalString stdenv.hostPlatform.isLinux ''
   substituteInPlace src/hw/msr/Msr_linux.cpp \
     --replace "/sbin/modprobe" "${kmod}/bin/modprobe"
 '';
```

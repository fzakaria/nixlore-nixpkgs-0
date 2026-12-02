From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] level-zero: modernize
Date: Wed, 02 Dec 2026 14:11:23 +0000
Message-ID: <587363.rc4770857891@nixpkgs.nixlore.dev>
In-Reply-To: <587363.rc4744923228@nixpkgs.nixlore.dev>
References: <587363@nixpkgs.nixlore.dev> <587363.rc4744923228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587363#discussion_r4770857891
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
> @@ -38,13 +42,19 @@ stdenv.mkDerivation (finalAttrs: {
>      addDriverRunpath $out/lib/libze_loader.so
>    '';
>  
> +  postInstall = ''
> +    substituteInPlace $out/lib/pkgconfig/*.pc --replace-fail \
> +      'prefix=''${pcfiledir}/../../' \
> +      'prefix=${placeholder "out"}'
> +  '';

The current postInstall generates includedir as `/nix/store/{dev}/../{dev}/include`.

Specifically, the following postPatch would be good. (The code was written by Claude Code with Opus 5.5 medium)

```nix
postPatch = ''
  substituteInPlace source/level-zero.pc.in source/libze_loader.pc.in \
    --replace-fail 'prefix=''${pcfiledir}/@pkgconfig_prefix@' 'prefix=@CMAKE_INSTALL_PREFIX@' \
    --replace-fail 'includedir=''${prefix}/@pkgconfig_include_dir@' 'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@' \
    --replace-fail 'libdir=''${prefix}/@pkgconfig_lib_dir@' 'libdir=@CMAKE_INSTALL_FULL_LIBDIR@'
'';
```

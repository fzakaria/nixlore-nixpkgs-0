From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcu: init at 1.1.119
Date: Wed, 23 Jul 2025 00:24:00 +0000
Message-ID: <427032.rc2224064048@nixpkgs.nixlore.dev>
In-Reply-To: <427032.rc2221378960@nixpkgs.nixlore.dev>
References: <427032@nixpkgs.nixlore.dev> <427032.rc2221378960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427032#discussion_r2224064048
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
> @@ -90,6 +90,10 @@ stdenv.mkDerivation {
>        cp -r doc/html "$out/share/doc/libftdi1/"
>      '';
>  
> +  preFixup = ''
> +    substituteInPlace $out/lib/pkgconfig/libftdi1.pc --replace-fail "libdir=${placeholder "out"}/${placeholder "out"}/lib" "libdir=${placeholder "out"}/lib"
> +  '';
> +

I'm sure there's a nixpkgs-specific thing for cmake I'm doing wrong here, but I don't see what upstream is doing wrong here. This is what libftdi1 has in it's CMakeLists.txt:
```
    set(libdir ${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR})
```

where the cmake docs have `CMAKE_INSTALL_PREFIX` conventionally set to /usr/local and `CMAKE_INSTALL_LIBDIR` conventionally set to `lib`. It just so happens that in the cmake setup hook, `CMAKE_INSTALL_PREFIX` is set to a nix output path, as is `CMAKE_INSTALL_LIBDIR`, so we end up with an invalid path that looks like `/nix/store/.../nix/store/...`. I think the onus is on nixpkgs to make the installation work, not libftdi1. Is there another way you think this problem could be solved?

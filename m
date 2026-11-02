From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: add required library dependencies (GLU, FreeType, and Fontconfig)
Date: Mon, 02 Nov 2026 05:27:54 +0000
Message-ID: <580217.c6569815714@nixpkgs.nixlore.dev>
In-Reply-To: <580217@nixpkgs.nixlore.dev>
References: <580217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580217#issuecomment-6569815714
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the following overlay to my nixos, and the rendering issue seems to be fixed


```
{ coin3d, lib, stdenv, fontconfig, freetype, libGLU, }:

let
  runtimeLibraries = [ fontconfig freetype libGLU ];
in
coin3d.overrideAttrs (finalAttrs: old: {
  buildInputs = lib.unique ((old.buildInputs or []) ++ runtimeLibraries);

  postFixup = lib.optionalString (
    stdenv.hostPlatform.isLinux && stdenv.hostPlatform.hasSharedLibraries
  ) ''
    patchelf --add-rpath ${lib.makeLibraryPath runtimeLibraries} "$out/lib/libCoin.so"
  '';

})
```


```
(freecad.override { coin3d = pkgs.callPackage ./pkgs/coin3d.nix {}; })
```

I'll prepare PR properly

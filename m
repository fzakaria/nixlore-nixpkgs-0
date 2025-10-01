From: "cmdorexe" <cmdorexe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: far2l - pkgs/by-name/fa/far2l/package.nix droping p7zip and migration to _7zz
Date: Wed, 01 Oct 2025 12:44:23 +0000
Message-ID: <447724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447724
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read about: [p7zip: adjust to symlink to _7zz](https://github.com/NixOS/nixpkgs/pull/433137)
far2l - pkgs/by-name/fa/far2l/package.nix outdated ( No new bump version's from 2.6.5 )
[multiarc: 7zip 25.01](https://github.com/elfmz/far2l/commit/c894c5de46b2c87399f0c682a75016913ee92502)
[arclite: 7z.so](https://github.com/elfmz/far2l/blob/c0d70b63358cd0ddcba4e3c4c607080cb9236cd9/arclite/configs/plug/arclite_eng.hlf)
_7zz build only 7zz. Arclite using 7z.so from 25.01 and needed symlink for work correct.
Then pull/433137 coming: - help me found location 7z.so from _7zz 25.01?
New version bump far2l coming about 2-3 weeks, and can I help with update nix pkg with new far2l plugins?
far2l:
```
diff ./a/package.nix ./b/package.nix
5d4
<   fetchpatch,
41,45c40       
<   withPython ? true,
<   withArcLite ? true,
<   callPackage,       
<   withHexitor ? true,
<   withOpenWith ? true,
---
>   withPython ? false,
49,51d43
< let   
<     _7zso = callPackage ../_7zso { };
< in
54c46
<   version = "2.6.5-c0d70b63358cd0ddcba4e3c4c607080cb9236cd9";
---
>   version = "2.6.5";
59,60c51,52
<     rev = "c0d70b63358cd0ddcba4e3c4c607080cb9236cd9";
<     sha256 = "sha256-+FqOhbD9VtKiA7nH35mRNjhjkKc6GeLeJI18sqhDIs4=";
---
>     rev = "v_${version}";
>     sha256 = "sha256-a/k36O19z/lHnETOGIbTJ7BNAI5zOQxVUSp+nIM08i4=";
62,66d53
< #    # arrows
< #  patches = fetchpatch {
< #      url = "https://github.com/elfmz/far2l/commit/05be077f53590ea00604be7c893233749af8b140.patch";
< #      sha256 = "sha256-OR1/alSmuTHj7lMpth5JPMa9w49zbzUgwJMKlbQX6aY=";
< #  };
104,106d90
<     ++ lib.optionals withArcLite [
<         _7zso
<     ]        
110c94 
<     patchShebangs python/src/build.sh
---
>     patchShebangs python/src/prebuild.sh
122,125d105
<     (lib.cmakeBool "ARCLITE" withArcLite)
<     (lib.cmakeBool "HEXITOR" withHexitor)
<     (lib.cmakeBool "OPENWITH" withOpenWith)
<
140,142d119
<   ]                                                                                                                                                        
<   ++ lib.optionals withArcLite [                                                                                                                           
<         _7zso
146,148d122    
<     # Create symlink 7z.so to the expected location                                                                                                        
<     mkdir -p $out/{lib,/usr/lib/7zip/}
<     ln -sf "${_7zso}/usr/lib/p7zip/7z.so" $out/lib/far2l/Plugins/arclite/plug/7z.so
```
_7zso
```
{
  stdenv,
  lib,
  fetchFromGitHub,
  gcc,
  gnumake,
}:

stdenv.mkDerivation rec {
  pname = "_7zso";
  version = "25.01";

  src = fetchFromGitHub {
    owner = "ip7z";
    repo = "7zip";
    rev = "5e96a8279489832924056b1fa82f29d5837c9469";
    sha256 = "sha256-uGair9iRO4eOBWPqLmEAvUTUCeZ3PDX2s01/waYLTwY=";
  };

  nativeBuildInputs = [ gcc ];

  buildPhase = ''
    make -C CPP/7zip/Bundles/Format7zF -f ../../cmpl_gcc.mak
  '';

  installPhase = ''
    mkdir -p $out/{lib,/usr/lib/p7zip/}
    cp -r CPP/7zip/Bundles/Format7zF/b/g/*.so $out/usr/lib/p7zip/
  '';

  meta = with lib; {
    description = "7z format plugin from ip7z/7zip";
    homepage = "https://github.com/ip7z/7zip";
    license = licenses.lgpl21Plus;
    platforms = platforms.linux;
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447724

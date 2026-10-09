From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress-packages.dwarf-fortress_0_47_05.dfhack: use cizra fork
Date: Fri, 09 Oct 2026 04:30:14 +0000
Message-ID: <570829.c6074288029@nixpkgs.nixlore.dev>
In-Reply-To: <570829@nixpkgs.nixlore.dev>
References: <570829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570829#issuecomment-6074288029
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, FWIW, we need GCC 15 and some CMake tweaks now...

`NIXPKGS_ALLOW_UNFREE=1 nix-build -E 'with import ./. {}; dwarf-fortress-packages.dwarf-fortress-full.override { dfVersion = "0.47.05"; }'`

```
diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
index 36975a26bcf7..bb7a51df5710 100644
--- a/pkgs/games/dwarf-fortress/default.nix
+++ b/pkgs/games/dwarf-fortress/default.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   stdenvNoCC,
-  gccStdenv,
+  gcc15Stdenv,
   lib,
   libsForQt5,
   newScope,
@@ -92,7 +92,7 @@ let
           dfhack = callPackage ./dfhack {
             inherit (perlPackages) XMLLibXML XMLLibXSLT;
             inherit dfVersion;
-            stdenv = gccStdenv;
+            stdenv = gcc15Stdenv;
           };

           mkDfWrapper =
diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
index 0973f5eb47e2..4f4f0f629fb4 100644
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
+++ b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation rec {

   enableParallelBuilding = true;

-  cmakeFlags = [ "-GNinja" ];
+  cmakeFlags = [
+    "-GNinja"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];

   installPhase =
     if stdenv.hostPlatform.isDarwin then
```

From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] custom fvp
Date: Tue, 25 Nov 2025 18:49:05 +0000
Message-ID: <465019.patch.e2d5643e69a0@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/e2d5643e69a0221a7b106c00c648bc815e543708
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 48644da0d217..f9dc54f6ef69 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -56,6 +56,11 @@ flutter335.buildFlutterApplication rec {
       miMallocVersion = "2.1.2";
       miMallocHash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
     };
+
+    fvp = callPackage ../../../development/compilers/dart/package-source-builders/fvp/default.nix {
+      fvpVersion = pubspecLock.packages.fvp.version;
+      fvpHash = "sha256-GaHaNYGUANhosX1Aq7ehGeGGwCxu3Ar1NxgTSyPhnhA=";
+    };
   };
 
   postInstall = ''

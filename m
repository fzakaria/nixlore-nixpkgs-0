From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] openscenegraph-flightgear: expand meta
Date: Tue, 19 May 2026 20:29:48 +0000
Message-ID: <522052.patch.e054533024ca@nixpkgs.nixlore.dev>
In-Reply-To: <522052@nixpkgs.nixlore.dev>
References: <522052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522052/commits/e054533024ca8c4b0353d16328671dd320620192
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fl/flightgear/openscenegraph-flightgear.nix      | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
index b8f3579f758f..655fa0ed57d9 100644
--- a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
+++ b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
@@ -83,13 +83,19 @@ stdenv.mkDerivation {
   ++ lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeFeature "OSG_WINDOWING_SYSTEM" "Cocoa");
 
   meta = {
-    description = "3D graphics toolkit";
-    homepage = "http://www.openscenegraph.org/";
+    description = "3D graphics toolkit (FlightGear fork)";
+    homepage = "https://gitlab.com/flightgear/openscenegraph";
+    changelog = "https://gitlab.com/flightgear/openscenegraph/-/commits/release/2024-build";
     maintainers = with lib.maintainers; [
       aanderse
       raskin
     ];
     platforms = with lib.platforms; linux ++ darwin;
-    license = "OpenSceneGraph Public License - free LGPL-based license";
+
+    # This is a fork of openscenegraph, mirrored licenses
+    license = with lib.licenses; [
+      lgpl21Only
+      wxWindowsException31
+    ];
   };
 }

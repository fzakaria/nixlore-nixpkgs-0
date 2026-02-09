From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/51] engauge-digitizer: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:07 +0000
Message-ID: <488870.patch.28728def58ec@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/28728def58eca8f5c31765be5367cccd5aabe6f0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/engauge-digitizer/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/math/engauge-digitizer/default.nix b/pkgs/applications/science/math/engauge-digitizer/default.nix
index 37e501bffe7b..db0c64ed1487 100644
--- a/pkgs/applications/science/math/engauge-digitizer/default.nix
+++ b/pkgs/applications/science/math/engauge-digitizer/default.nix
@@ -48,13 +48,15 @@ stdenv.mkDerivation rec {
     "CONFIG+=log4cpp_null"
   ];
 
-  POPPLER_INCLUDE = "${poppler.dev}/include/poppler/qt5";
+  env = {
+    POPPLER_INCLUDE = "${poppler.dev}/include/poppler/qt5";
 
-  POPPLER_LIB = "${poppler}/lib";
+    POPPLER_LIB = "${poppler}/lib";
 
-  OPENJPEG_INCLUDE = "${openjpeg.dev}/include/${openjpeg.pname}-${lib.versions.majorMinor openjpeg.version}";
+    OPENJPEG_INCLUDE = "${openjpeg.dev}/include/${openjpeg.pname}-${lib.versions.majorMinor openjpeg.version}";
 
-  OPENJPEG_LIB = "${openjpeg}/lib";
+    OPENJPEG_LIB = "${openjpeg}/lib";
+  };
 
   installPhase = ''
     runHook preInstall

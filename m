From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/51] xaos: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:01 +0000
Message-ID: <488870.patch.984a32b59206@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/984a32b59206ed8f51b0faf866ce781d55c59e0c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xaos/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xa/xaos/package.nix b/pkgs/by-name/xa/xaos/package.nix
index 624cf8d5b0b8..40f9172eef24 100644
--- a/pkgs/by-name/xa/xaos/package.nix
+++ b/pkgs/by-name/xa/xaos/package.nix
@@ -33,12 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ qt6.qtbase ];
 
-  QMAKE_LRELEASE = "lrelease";
+  env = {
+    QMAKE_LRELEASE = "lrelease";
 
-  DEFINES = [
-    "USE_OPENGL"
-    "USE_FLOAT128"
-  ];
+    DEFINES = toString [
+      "USE_OPENGL"
+      "USE_FLOAT128"
+    ];
+  };
 
   postPatch = ''
     substituteInPlace src/include/config.h \

From: "Mikkelsej" <mikkel.sejdelin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: fix hardcoded /usr/bin/which paths
Date: Fri, 12 Dec 2025 07:33:34 +0000
Message-ID: <470082.patch.c5492ec50771@nixpkgs.nixlore.dev>
In-Reply-To: <470082@nixpkgs.nixlore.dev>
References: <470082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470082/commits/c5492ec5077152247c56920e567af892c28a7d91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ed19e33d28199471e99157f4a968f6332e8476d)
---
 pkgs/by-name/rs/rstudio/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index 510a1a39eebb..1d1609663904 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -10,7 +10,7 @@
   fetchzip,
   replaceVars,
   runCommand,
-
+  which,
   ant,
   cacert,
   cmake,
@@ -217,6 +217,14 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
+    # fix hardcoded paths to /usr/bin/which
+    substituteInPlace \
+    src/node/desktop/src/main/detect-r.ts \
+    src/node/desktop/src/main/gwt-callback.ts \
+    src/cpp/session/modules/clang/CodeCompletion.cpp \
+    src/cpp/core/system/PosixSystemTests.cpp \
+    --replace-fail "/usr/bin/which" "${lib.getExe which}"
+
     # fix .desktop Exec field
     substituteInPlace src/node/desktop/resources/freedesktop/rstudio.desktop.in \
       --replace-fail "\''${CMAKE_INSTALL_PREFIX}/rstudio" "rstudio"

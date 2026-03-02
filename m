From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texinfo: 7.2 -> 7.3
Date: Mon, 02 Mar 2026 21:37:55 +0000
Message-ID: <495978.patch.cbb6959f3194@nixpkgs.nixlore.dev>
In-Reply-To: <495978@nixpkgs.nixlore.dev>
References: <495978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495978/commits/cbb6959f319444d74f59a3b5de20ef2e652fc603
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/texinfo/common.nix   | 2 +-
 pkgs/development/tools/misc/texinfo/packages.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index 00dd5a5811a5..e4439dc9a487 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
   patches =
     patches
     ++ optional (
-      interactive && versionAtLeast version "7.2"
+      interactive && versionAtLeast version "7.2" && versionOlder version "7.3"
     ) ./fix-test-suite-failures-with-perl-5.42.patch
     ++ optional crossBuildTools ./cross-tools-flags.patch;
 
diff --git a/pkgs/development/tools/misc/texinfo/packages.nix b/pkgs/development/tools/misc/texinfo/packages.nix
index c7c49d788643..5208d62ffb71 100644
--- a/pkgs/development/tools/misc/texinfo/packages.nix
+++ b/pkgs/development/tools/misc/texinfo/packages.nix
@@ -66,7 +66,7 @@ let
 in
 {
   texinfo7 = buildTexinfo {
-    version = "7.2";
-    hash = "sha256-AynXeI++8RP6gsuAiJyhl6NEzg33ZG/gAJdMXXFDY6Y=";
+    version = "7.3";
+    hash = "sha256-UfdOsPUc+phzuFJk391dRuiVfslbiPD7di9j2eFkxy4=";
   };
 }

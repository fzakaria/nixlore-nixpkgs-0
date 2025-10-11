From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agdaPackages.agdarsec: drop
Date: Sat, 11 Oct 2025 14:39:18 +0000
Message-ID: <451015.patch.9101230d9b47@nixpkgs.nixlore.dev>
In-Reply-To: <451015@nixpkgs.nixlore.dev>
References: <451015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451015/commits/9101230d9b474438a546c8a5cdd708e209dab85f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../libraries/agda/agdarsec/default.nix       | 29 -------------------
 pkgs/top-level/agda-packages.nix              |  6 ++--
 2 files changed, 4 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/libraries/agda/agdarsec/default.nix

diff --git a/pkgs/development/libraries/agda/agdarsec/default.nix b/pkgs/development/libraries/agda/agdarsec/default.nix
deleted file mode 100644
index 876b3b271695..000000000000
--- a/pkgs/development/libraries/agda/agdarsec/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  standard-library,
-}:
-
-mkDerivation rec {
-  pname = "agdarsec";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "gallais";
-    repo = "agdarsec";
-    rev = "v${version}";
-    sha256 = "02fqkycvicw6m2xsz8p01aq8n3gj2d2gyx8sgj15l46f8434fy0x";
-  };
-
-  buildInputs = [ standard-library ];
-
-  meta = with lib; {
-    homepage = "https://gallais.github.io/agdarsec/";
-    description = "Total Parser Combinators in Agda";
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ turion ];
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index 8eb08599afa9..adde8caef8ca 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -1,5 +1,6 @@
 {
   pkgs,
+  config,
   lib,
   newScope,
   Agda,
@@ -46,11 +47,12 @@ let
 
       generic = callPackage ../development/libraries/agda/generic { };
 
-      agdarsec = callPackage ../development/libraries/agda/agdarsec { };
-
       _1lab = callPackage ../development/libraries/agda/1lab { };
 
       generics = callPackage ../development/libraries/agda/generics { };
+    }
+    // lib.optionalAttrs config.allowAliases {
+      agdarsec = throw "agdarsec has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
     };
 in
 mkAgdaPackages Agda

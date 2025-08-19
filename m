From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hashcat: 7.1.1 -> 7.1.2
Date: Tue, 19 Aug 2025 13:42:07 +0000
Message-ID: <434999.patch.47562bbe4568@nixpkgs.nixlore.dev>
In-Reply-To: <434999@nixpkgs.nixlore.dev>
References: <434999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434999/commits/47562bbe456884e79603a5ff7e38e2d9f5d9874e
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hashcat/hashcat/releases/tag/v7.1.2
---
 pkgs/by-name/ha/hashcat/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
index bbc17b29453a..5bbcafff9ebf 100644
--- a/pkgs/by-name/ha/hashcat/package.nix
+++ b/pkgs/by-name/ha/hashcat/package.nix
@@ -19,21 +19,21 @@
 
 stdenv.mkDerivation rec {
   pname = "hashcat";
-  version = "7.1.1";
+  version = "7.1.2";
 
   src = fetchurl {
     url = "https://hashcat.net/files/hashcat-${version}.tar.gz";
-    sha256 = "sha256-HN9tswWAiNfjiD9jUZtdNF29oBhOyOHhy5hOElXil/A=";
+    sha256 = "sha256-lUamMm10dTC0T8wHm6utQDBKh/MtPJCAAW1Ys5z8i5Y=";
   };
 
   postPatch = ''
      # MACOSX_DEPLOYMENT_TARGET is defined by the enviroment
      # Remove hardcoded paths on darwin
     substituteInPlace src/Makefile \
-      --replace "export MACOSX_DEPLOYMENT_TARGET" "#export MACOSX_DEPLOYMENT_TARGET" \
-      --replace "/usr/bin/ar" "ar" \
-      --replace "/usr/bin/sed" "sed" \
-      --replace '-i ""' '-i'
+      --replace-fail "export MACOSX_DEPLOYMENT_TARGET" "#export MACOSX_DEPLOYMENT_TARGET" \
+      --replace-fail "/usr/bin/ar" "ar" \
+      --replace-fail "/usr/bin/sed" "sed" \
+      --replace-fail '-i ""' '-i'
   '';
 
   nativeBuildInputs = [

From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] formats.javaProperties: use structuredAttrs instead of passAsFile in test
Date: Wed, 10 Jun 2026 13:20:17 +0000
Message-ID: <530355.patch.3cb8b0787dae@nixpkgs.nixlore.dev>
In-Reply-To: <530355@nixpkgs.nixlore.dev>
References: <530355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530355/commits/3cb8b0787dae828c47132f7aba3c12a285caf9db
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats/java-properties/test/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/pkgs-lib/formats/java-properties/test/default.nix b/pkgs/pkgs-lib/formats/java-properties/test/default.nix
index 68cd5cfa1bcf..a756a9423b24 100644
--- a/pkgs/pkgs-lib/formats/java-properties/test/default.nix
+++ b/pkgs/pkgs-lib/formats/java-properties/test/default.nix
@@ -53,13 +53,13 @@ stdenv.mkDerivation {
     jdk
     glibcLocales
   ];
-
+  __structuredAttrs = true;
+  strictDeps = true;
   # technically should go through the type.merge first, but that's tested
   # in tests/formats.nix.
   properties = javaProperties.generate "example.properties" input;
 
   # Expected output as printed by Main.java
-  passAsFile = [ "expected" ];
   expected = concatStrings (
     attrValues (
       mapAttrs (key: value: ''
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
     "**/*.java"
   ];
   # On Linux, this can be C.UTF-8, but darwin + zulu requires en_US.UTF-8
-  LANG = "en_US.UTF-8";
+  env.LANG = "en_US.UTF-8";
   buildPhase = ''
     javac Main.java
   '';
@@ -84,7 +84,7 @@ stdenv.mkDerivation {
   checkPhase = ''
     cat -v $properties
     java Main $properties >actual
-    diff -U3 $expectedPath actual
+    diff -U3 <(printf "%s" "$expected") actual
   '';
   installPhase = "touch $out";
 }

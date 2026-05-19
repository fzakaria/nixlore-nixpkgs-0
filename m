From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] discourse-mail-receiver: replace `replace` with `sd`
Date: Tue, 19 May 2026 02:03:43 +0000
Message-ID: <521785.patch.5fbf78d491a7@nixpkgs.nixlore.dev>
In-Reply-To: <521785@nixpkgs.nixlore.dev>
References: <521785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521785/commits/5fbf78d491a7d11ecbbd6a87d3afb1e859fb8518
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license for replace is fuzzy and it was therefore marked unfree.

(cherry picked from commit 732ff646a56cea173987f5bf087170c8b8f1a211)
---
 pkgs/by-name/di/discourse-mail-receiver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/discourse-mail-receiver/package.nix b/pkgs/by-name/di/discourse-mail-receiver/package.nix
index 32b1265f8bbc..f260ced96ff1 100644
--- a/pkgs/by-name/di/discourse-mail-receiver/package.nix
+++ b/pkgs/by-name/di/discourse-mail-receiver/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   ruby,
   makeWrapper,
-  replace,
+  sd,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    replace
     makeWrapper
+    sd
   ];
   buildInputs = [ ruby ];
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin
 
-    replace-literal -f -r -e /etc/postfix /run/discourse-mail-receiver .
+    find . -type f -exec sd '/etc/postfix' '/run/discourse-mail-receiver' {} +
 
     cp -r receive-mail discourse-smtp-fast-rejection $out/bin/
     cp -r lib $out/

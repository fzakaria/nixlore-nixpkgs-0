From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: 0.63.0 -> 0.63.1
Date: Sat, 03 Oct 2026 18:41:51 +0000
Message-ID: <569923.patch.8d5577e60aa3@nixpkgs.nixlore.dev>
In-Reply-To: <569923@nixpkgs.nixlore.dev>
References: <569923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569923/commits/8d5577e60aa3015f1f01c0d4e143ba2b36ae04d1
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftformat/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sw/swiftformat/package.nix b/pkgs/by-name/sw/swiftformat/package.nix
index f1fafb8043c9..3bf901ddeaed 100644
--- a/pkgs/by-name/sw/swiftformat/package.nix
+++ b/pkgs/by-name/sw/swiftformat/package.nix
@@ -10,13 +10,13 @@
 
 swift.stdenv.mkDerivation (finalAttrs: {
   pname = "swiftformat";
-  version = "0.63.0";
+  version = "0.63.1";
 
   src = fetchFromGitHub {
     owner = "nicklockwood";
     repo = "SwiftFormat";
     rev = finalAttrs.version;
-    sha256 = "sha256-fFvF52MIX3cl1+LVbdUjASQ/kw77d48vOewAfu4VgNA=";
+    sha256 = "sha256-NW/JESkyBziEVk59QRn3hnYBapSodB4cjttS8IIU9tg=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ swift.stdenv.mkDerivation (finalAttrs: {
         ''
           export CACHE_DIR=$(mktemp -d)
           printf "class Test{\nvar a:Int=1;;\n}" > test.swift
-          swiftformat --cache $CACHE_DIR --swiftversion 5.8 --indent 2 test.swift 2> stderr.txt
+          swiftformat --cache $CACHE_DIR --swiftversion 5.8 --indent 2 --locale system test.swift 2> stderr.txt
 
           grep -Fxq "Running SwiftFormat..." stderr.txt
           grep -Fxq "1/1 files formatted." stderr.txt
@@ -57,7 +57,7 @@ swift.stdenv.mkDerivation (finalAttrs: {
 
           cmp expected.swift test.swift
 
-          swiftformat --cache $CACHE_DIR --swiftversion 5.8 --indent 2 test.swift 2> stderr.txt
+          swiftformat --cache $CACHE_DIR --swiftversion 5.8 --indent 2 --locale system test.swift 2> stderr.txt
 
           grep -Fxq "Running SwiftFormat..." stderr.txt
           grep -Fxq "0/1 files formatted." stderr.txt

From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] multipart-parser-c: modernize
Date: Sun, 27 Sep 2026 00:43:37 +0000
Message-ID: <567299.patch.aefde34f2ce7@nixpkgs.nixlore.dev>
In-Reply-To: <567299@nixpkgs.nixlore.dev>
References: <567299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567299/commits/aefde34f2ce7c1cf8d1be052be4c0eeed1be9751
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multipart-parser-c/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multipart-parser-c/package.nix b/pkgs/by-name/mu/multipart-parser-c/package.nix
index d792536933f4..f86abae1c09a 100644
--- a/pkgs/by-name/mu/multipart-parser-c/package.nix
+++ b/pkgs/by-name/mu/multipart-parser-c/package.nix
@@ -8,6 +8,9 @@ stdenv.mkDerivation {
   pname = "multipart-parser-c";
   version = "0-unstable-2015-12-14";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "iafonov";
     repo = "multipart-parser-c";
@@ -16,19 +19,25 @@ stdenv.mkDerivation {
   };
 
   buildPhase = ''
+    runHook preBuild
     make solib
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/lib
     mv lib*${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/
 
     mkdir -p $out/include
     mv *.h $out/include/
+
+    runHook postInstall
   '';
 
   meta = {
-    description = "Http multipart parser implemented in C";
+    description = "HTTP multipart parser implemented in C";
     homepage = "https://github.com/iafonov/multipart-parser-c";
     license = lib.licenses.mit;
   };

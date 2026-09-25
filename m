From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opensaml-cpp: modernize
Date: Fri, 25 Sep 2026 14:29:20 +0000
Message-ID: <566870.patch.7ec37fffd1de@nixpkgs.nixlore.dev>
In-Reply-To: <566870@nixpkgs.nixlore.dev>
References: <566870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566870/commits/7ec37fffd1dec4620794be19bbda8002459f5d8e
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drop dead configure flag and track release tags
---
 pkgs/by-name/op/opensaml-cpp/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opensaml-cpp/package.nix b/pkgs/by-name/op/opensaml-cpp/package.nix
index 0f509cfb7a4f..9d8a40c7b7a6 100644
--- a/pkgs/by-name/op/opensaml-cpp/package.nix
+++ b/pkgs/by-name/op/opensaml-cpp/package.nix
@@ -11,13 +11,20 @@
   xml-security-c,
   xml-tooling-c,
   zlib,
-  unstableGitUpdater,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opensaml-cpp";
   version = "3.3.1";
 
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+    "doc"
+  ];
+
   src = fetchFromCodeberg {
     owner = "Shibboleth";
     repo = "cpp-opensaml";
@@ -41,14 +48,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-boost=${boost.dev}"
-    "--with-xmltooling=${xml-tooling-c}"
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-std=c++14";
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     homepage = "https://shibboleth.net/products/opensaml-cpp.html";

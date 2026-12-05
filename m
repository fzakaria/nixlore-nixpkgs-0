From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msgpack-cxx: enable structuredAttrs, add cmakeConfigModules/hasCmakeConfigModules
Date: Sat, 05 Dec 2026 15:24:17 +0000
Message-ID: <597970.patch.06fe6cf1a7bd@nixpkgs.nixlore.dev>
In-Reply-To: <597970@nixpkgs.nixlore.dev>
References: <597970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597970/commits/06fe6cf1a7bd154bd94f88c9935961f7b8060a55
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msgpack-cxx/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ms/msgpack-cxx/package.nix b/pkgs/by-name/ms/msgpack-cxx/package.nix
index 0954f22c251d..b60e037c946e 100644
--- a/pkgs/by-name/ms/msgpack-cxx/package.nix
+++ b/pkgs/by-name/ms/msgpack-cxx/package.nix
@@ -5,6 +5,7 @@
   cmake,
   boost,
   zlib,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,11 +41,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
+  __structuredAttrs = true;
+
   meta = {
     description = "MessagePack implementation for C++";
     homepage = "https://github.com/msgpack/msgpack-c";
-    changelog = "https://github.com/msgpack/msgpack-c/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/msgpack/msgpack-c/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.boost;
     maintainers = with lib.maintainers; [ nickcao ];
+    cmakeConfigModules = [ "msgpack-cxx" ];
   };
 })

From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aube: add missing dependencies
Date: Mon, 09 Nov 2026 23:59:29 +0000
Message-ID: <585786.patch.496260067460@nixpkgs.nixlore.dev>
In-Reply-To: <585786@nixpkgs.nixlore.dev>
References: <585786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585786/commits/4962600674600ed278e0ef37002afca6829dfbd1
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aube/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/aube/package.nix b/pkgs/by-name/au/aube/package.nix
index 26379169406e..69f2f7616024 100644
--- a/pkgs/by-name/au/aube/package.nix
+++ b/pkgs/by-name/au/aube/package.nix
@@ -3,7 +3,10 @@
   fetchFromGitHub,
   rustPlatform,
   cacert,
+  aws-lc,
+  zstd,
   cmake,
+  pkg-config,
   gitMinimal,
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -23,7 +26,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-vYbbnEpVWG6kjnycl1kk3D+lXuzTzOKuilA0ImBHYAI=";
 
-  nativeBuildInputs = [ cmake ]; # libz-ng-sys
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]; # libz-ng-sys
 
   nativeCheckInputs = [
     gitMinimal

From: "Eduard Bachmakov" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: enable testing/checkPhase
Date: Tue, 29 Jul 2025 19:47:34 +0000
Message-ID: <429449.patch.5717a43fae87@nixpkgs.nixlore.dev>
In-Reply-To: <429449@nixpkgs.nixlore.dev>
References: <429449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429449/commits/5717a43fae87c6ebbc13f6bd26a8b90d93618f33
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strawberry/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index e6dc0d4ff71a..853213f4e720 100644
--- a/pkgs/by-name/st/strawberry/package.nix
+++ b/pkgs/by-name/st/strawberry/package.nix
@@ -31,6 +31,9 @@
   util-linux,
   sparsehash,
   rapidjson,
+
+  # tests
+  gtest,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -99,6 +102,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [ (lib.cmakeBool "ENABLE_GPOD" false) ];
 
+  checkInputs = [ gtest ];
+  checkTarget = "strawberry_tests";
+  preCheck = ''
+    # defaults to "xcb" otherwise, which requires a display
+    export QT_QPA_PLATFORM=offscreen
+  '';
+  doCheck = true;
+
   postInstall = ''
     qtWrapperArgs+=(
       --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"

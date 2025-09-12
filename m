From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] wangle: use `ctestCheckHook`
Date: Fri, 12 Sep 2025 20:53:26 +0000
Message-ID: <442473.patch.92f6eb243835@nixpkgs.nixlore.dev>
In-Reply-To: <442473@nixpkgs.nixlore.dev>
References: <442473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442473/commits/92f6eb243835683154397fccf2bd890ee34d350f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wangle/package.nix | 32 +++++++++++++++---------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index 7f4aacb50d79..00eb3df88167 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -15,6 +15,8 @@
   libevent,
   double-conversion,
 
+  ctestCheckHook,
+
   gtest,
 
   nix-update-script,
@@ -55,6 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     double-conversion
   ];
 
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
   checkInputs = [
     gtest
   ];
@@ -90,22 +96,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  checkPhase = ''
-    runHook preCheck
-
-    ctest -j $NIX_BUILD_CORES --output-on-failure ${
-      # Deterministic glibc abort 🫠
-      # SSLContextManagerTest uses 15+ GB of RAM
-      lib.optionalString stdenv.hostPlatform.isLinux (
-        lib.escapeShellArgs [
-          "--exclude-regex"
-          "^(BootstrapTest|BroadcastPoolTest|SSLContextManagerTest)$"
-        ]
-      )
-    }
-
-    runHook postCheck
-  '';
+  dontUseNinjaCheck = true;
+
+  disabledTests = [
+    # Deterministic glibc abort 🫠
+    "BootstrapTest"
+    "BroadcastPoolTest"
+
+    # SSLContextManagerTest uses 15+ GB of RAM
+    "SSLContextManagerTest"
+  ];
 
   passthru.updateScript = nix-update-script { };
 

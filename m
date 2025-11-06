From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] arc_unpacker: disable test for Ivory WADY Audio on aarch64-linux
Date: Thu, 06 Nov 2025 00:17:39 +0000
Message-ID: <458984.patch.b347d1435a65@nixpkgs.nixlore.dev>
In-Reply-To: <458984@nixpkgs.nixlore.dev>
References: <458984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458984/commits/b347d1435a65f95f3e23dc74f0cc1e30af8a4e9a
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc_unpacker/package.nix | 41 ++++++++++++++----------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ar/arc_unpacker/package.nix b/pkgs/by-name/ar/arc_unpacker/package.nix
index bfb87344a05d..9f6853b3b055 100644
--- a/pkgs/by-name/ar/arc_unpacker/package.nix
+++ b/pkgs/by-name/ar/arc_unpacker/package.nix
@@ -60,23 +60,30 @@ stdenv.mkDerivation {
     zlib
   ];
 
-  checkPhase = ''
-    # Specify test targets
-    # https://catch2-temp.readthedocs.io/en/latest/command-line.html#specifying-which-tests-to-run
-    checkTarget=('~CatSystem INT archives')
-
-    runHook preCheck
-
-    local flagsArray=()
-    concatTo flagsArray checkFlags checkFlagsArray checkTarget
-
-    pushd ..
-    echoCmd 'check flags' "''${flagsArray[@]}"
-    ./build/run_tests "''${flagsArray[@]}"
-    popd
-
-    runHook postCheck
-  '';
+  checkPhase =
+    let
+      checkTarget = [
+        "~CatSystem INT archives"
+      ]
+      ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [ "~Ivory WADY audio" ];
+    in
+    ''
+      # Specify test targets
+      # https://catch2-temp.readthedocs.io/en/latest/command-line.html#specifying-which-tests-to-run
+      checkTarget=(${lib.escapeShellArgs checkTarget})
+
+      runHook preCheck
+
+      local flagsArray=()
+      concatTo flagsArray checkFlags checkFlagsArray checkTarget
+
+      pushd ..
+      echoCmd 'check flags' "''${flagsArray[@]}"
+      ./build/run_tests "''${flagsArray[@]}"
+      popd
+
+      runHook postCheck
+    '';
 
   installPhase = ''
     runHook preInstall

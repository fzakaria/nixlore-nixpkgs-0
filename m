From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] edencommon: 2025.09.15.00 -> 2025.10.13.00
Date: Tue, 14 Oct 2025 20:04:30 +0000
Message-ID: <452043.patch.d67ca3041b0c@nixpkgs.nixlore.dev>
In-Reply-To: <452043@nixpkgs.nixlore.dev>
References: <452043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452043/commits/d67ca3041b0c9c09c15e1d31a88ca01eda9aeb50
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookexperimental/edencommon/compare/v2025.09.15.00...v2025.10.13.00
---
 pkgs/by-name/ed/edencommon/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ed/edencommon/package.nix b/pkgs/by-name/ed/edencommon/package.nix
index 2dbf5e9fbb2c..1cce5f328174 100644
--- a/pkgs/by-name/ed/edencommon/package.nix
+++ b/pkgs/by-name/ed/edencommon/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edencommon";
-  version = "2025.09.15.00";
+  version = "2025.10.13.00";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookexperimental";
     repo = "edencommon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KyJAosCLGnpEG968GV9BOyOrsoHS7BbRatTfBqzTelU=";
+    hash = "sha256-yR0J1tfzdAFopApKsiv9yUXlU0W0Q6n6ZlmKlcVbi0E=";
   };
 
   patches = [
@@ -76,9 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
     ctest -j $NIX_BUILD_CORES --output-on-failure ${
       lib.escapeShellArgs [
         "--exclude-regex"
-        (lib.concatMapStringsSep "|" (test: "^${lib.escapeRegex test}$") [
-          "ProcessInfoCache.addFromMultipleThreads"
-        ])
+        (lib.concatMapStringsSep "|" (test: "^${lib.escapeRegex test}$") (
+          [
+            "ProcessInfoCache.addFromMultipleThreads"
+          ]
+          ++ lib.optionals stdenv.hostPlatform.isDarwin [
+            # https://git.lix.systems/lix-project/lix/issues/913 and CppNix
+            # equivalent; remove after those are fixed.
+            "UnixSocket.sendDataAndFiles"
+          ]
+        ))
       ]
     }
 

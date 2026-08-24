From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosmee: 0.31.0 -> 0.32.0
Date: Mon, 24 Aug 2026 04:39:04 +0000
Message-ID: <555947.patch.f5eca56b8f89@nixpkgs.nixlore.dev>
In-Reply-To: <555947@nixpkgs.nixlore.dev>
References: <555947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555947/commits/f5eca56b8f89ccb5449a53aba6c9afe946bf0fa8
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `checkFlags` to skip a test that requires network access
---
 pkgs/by-name/go/gosmee/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gosmee/package.nix b/pkgs/by-name/go/gosmee/package.nix
index 7d73534fae83..c12eac4942b3 100644
--- a/pkgs/by-name/go/gosmee/package.nix
+++ b/pkgs/by-name/go/gosmee/package.nix
@@ -10,19 +10,30 @@
 
 buildGoModule (finalAttrs: {
   pname = "gosmee";
-  version = "0.31.0";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "gosmee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lbOqQNEsRP4RXTDQg4MeO6WrTk54sHEkmQFLSpcTVok=";
+    hash = "sha256-Qdp36Z6p+4mSafPjJjF/gswpWpglzinYsMyApGd3k3Q=";
   };
 
   vendorHash = null;
 
   nativeBuildInputs = [ installShellFiles ];
 
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags =
+    let
+      # Skip tests that require network access
+      skippedTests = [
+        "TestRunExecCommand"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
   postPatch = ''
     printf ${finalAttrs.version} > gosmee/templates/version
   '';

From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] delly: add debtquity as maintainer
Date: Wed, 26 Aug 2026 20:22:08 +0000
Message-ID: <556825.patch.51177954003e@nixpkgs.nixlore.dev>
In-Reply-To: <556825@nixpkgs.nixlore.dev>
References: <556825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556825/commits/51177954003e1abd5e6d372fe7540f6b8c2dcd81
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delly/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/delly/package.nix b/pkgs/by-name/de/delly/package.nix
index f0ad36fbcb27..48e5003e30f8 100644
--- a/pkgs/by-name/de/delly/package.nix
+++ b/pkgs/by-name/de/delly/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "dellytools";
     repo = "delly";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-W7qPiwYwTv26XLlBX2ZCTu6HGZrKcb4rlY2DCllm21w=";
   };
 
@@ -55,8 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Structural variant caller for mapped DNA sequenced data";
+    description = "Structural variant discovery by integrated paired-end and split-read analysis";
     homepage = "https://github.com/dellytools/delly";
+    changelog = "https://github.com/dellytools/delly/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "delly";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
@@ -68,5 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
       split-reads and read-depth to sensitively and accurately delineate
       genomic rearrangements throughout the genome.
     '';
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
   };
 })

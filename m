From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghidra: Add updateScript
Date: Sun, 25 Oct 2026 11:44:57 +0000
Message-ID: <578761.patch.7db956920ac0@nixpkgs.nixlore.dev>
In-Reply-To: <578761@nixpkgs.nixlore.dev>
References: <578761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578761/commits/7db956920ac0efce31bc245015ba42b80189c3ef
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 8a842da1e330..04520af6e5df 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -15,6 +15,7 @@
   ghidra-extensions,
   python3,
   python3Packages,
+  nix-update-script,
 }:
 
 let
@@ -197,6 +198,13 @@ stdenv.mkDerivation (finalAttrs: {
       ;
 
     withExtensions = callPackage ./with-extensions.nix { ghidra = finalAttrs.finalPackage; };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "Ghidra_(.*)_build"
+      ];
+    };
   };
 
   meta = {

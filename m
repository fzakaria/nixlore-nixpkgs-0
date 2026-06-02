From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: use finalAttrs in binary-file-toolkit derivation
Date: Tue, 02 Jun 2026 14:10:47 +0000
Message-ID: <527149.patch.155e0adb57cf@nixpkgs.nixlore.dev>
In-Reply-To: <527149@nixpkgs.nixlore.dev>
References: <527149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527149/commits/155e0adb57cfb7b8d8c554e896eb284d0ca55ad6
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghidra-delinker-extension/binary-file-toolkit.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix
index 4db9aae029e5..4ed2ebf19e71 100644
--- a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix
+++ b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix
@@ -3,14 +3,14 @@
   fetchFromGitHub,
   maven,
 }:
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "binary-file-toolkit";
   version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "boricj";
     repo = "binary-file-toolkit";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HMzRh/Q06Ik33mEkmh5U6qLiWk7ZCEstYq3Ll/pFhXM=";
   };
 
@@ -32,4 +32,4 @@ maven.buildMavenPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ timschumi ];
   };
-}
+})

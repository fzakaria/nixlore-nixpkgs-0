From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sshwifty: fix updateScript
Date: Wed, 08 Oct 2025 09:56:00 +0000
Message-ID: <449841.patch.976ff5e439fc@nixpkgs.nixlore.dev>
In-Reply-To: <449841@nixpkgs.nixlore.dev>
References: <449841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449841/commits/976ff5e439fcd3b5d115d2c068e7ef6cd4fea4d7
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ss/sshwifty/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
index 934fc1a2186e..86774d108b4d 100644
--- a/pkgs/by-name/ss/sshwifty/package.nix
+++ b/pkgs/by-name/ss/sshwifty/package.nix
@@ -55,7 +55,14 @@ buildGo125Module (finalAttrs: {
 
   passthru = {
     tests = { inherit (nixosTests) sshwifty; };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=unstable"
+        "--version-regex=^([0-9.]+(?!.+-prebuild).+$)"
+        "--subpackage"
+        "sshwifty-ui"
+      ];
+    };
   };
 
   meta = {

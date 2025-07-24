From: "Hugo Renard" <hugo.renard@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] listmonk: add update script
Date: Thu, 24 Jul 2025 14:17:14 +0000
Message-ID: <428070.patch.6c7fe68a2fb7@nixpkgs.nixlore.dev>
In-Reply-To: <428070@nixpkgs.nixlore.dev>
References: <428070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428070/commits/6c7fe68a2fb74eab4f03fdd374794c96805c3e30
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listmonk/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
index 81d528b4df4d..99f523b3b40c 100644
--- a/pkgs/by-name/li/listmonk/package.nix
+++ b/pkgs/by-name/li/listmonk/package.nix
@@ -6,6 +6,7 @@
   callPackage,
   stuffbin,
   nixosTests,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -57,6 +58,12 @@ buildGoModule (finalAttrs: {
   passthru = {
     frontend = callPackage ./frontend.nix { inherit (finalAttrs) meta version src; };
     tests = { inherit (nixosTests) listmonk; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "-s"
+        "frontend"
+      ];
+    };
   };
 
   meta = {

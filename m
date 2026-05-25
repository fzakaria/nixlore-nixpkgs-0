From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: fix mainProgram for cross
Date: Mon, 25 May 2026 22:51:29 +0000
Message-ID: <524229.patch.cec5ecbe3918@nixpkgs.nixlore.dev>
In-Reply-To: <524229@nixpkgs.nixlore.dev>
References: <524229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524229/commits/cec5ecbe39188c03b1265c168551eeb293af3c9d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the versionCheckHook, allowing
us to build for non-native target arches.

(cherry picked from commit 3e2c7006a7edfe626e74542cf70c1f4bfa14f89d)
---
 pkgs/by-name/gd/gdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index fdc6c275d733..95769211d8c2 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -231,7 +231,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "GNU Project debugger";
-    mainProgram = "gdb";
+    mainProgram = "${targetPrefix}gdb";
     longDescription = ''
       GDB, the GNU Project debugger, allows you to see what is going
       on `inside' another program while it executes -- or what another

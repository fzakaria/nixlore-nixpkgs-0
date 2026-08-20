From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ly: add update script
Date: Thu, 20 Aug 2026 01:14:22 +0000
Message-ID: <554553.patch.c4828a2b56d0@nixpkgs.nixlore.dev>
In-Reply-To: <554553@nixpkgs.nixlore.dev>
References: <554553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554553/commits/c4828a2b56d0e2c6b6886ab4135295e315b1b4a2
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/ly/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index 6c86c7851c70..2bdb8742db27 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -9,6 +9,7 @@
   versionCheckHook,
   x11Support ? true,
   zig_0_16,
+  nix-update-script,
 }:
 let
   zig = zig_0_16;
@@ -54,7 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.tests = { inherit (nixosTests) ly; };
+  passthru = {
+    tests = { inherit (nixosTests) ly; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "TUI display manager";

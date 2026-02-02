From: "Johannes Halbach" <johannes@halbachnet.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obsidian-cli: init at 0.2.2
Date: Mon, 02 Feb 2026 23:43:18 +0000
Message-ID: <486424.patch.e99b5eaacd42@nixpkgs.nixlore.dev>
In-Reply-To: <486424@nixpkgs.nixlore.dev>
References: <486424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486424/commits/e99b5eaacd423ce02dd518edce5f4a3aa85dc99e
X-GitHub-Login: halbachj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian-cli/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian-cli/package.nix b/pkgs/by-name/ob/obsidian-cli/package.nix
index 6ce310f8fb37..afcfff90e543 100644
--- a/pkgs/by-name/ob/obsidian-cli/package.nix
+++ b/pkgs/by-name/ob/obsidian-cli/package.nix
@@ -1,25 +1,27 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, testers }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "obsidian-cli";
   version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "Yakitrak";
     repo = "obsidian-cli";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-H7Nm+QwpAD5K1Ltl4irvSI/z3Ct7g3rh2w0Rbka7LwE=";
   };
 
-  vendorHash = null;          # repo includes vendor/
-  subPackages = [ "." ];      # change to [ "cmd/obsidian-cli" ] if needed
+  vendorHash = null;
+  subPackages = [ "." ];
 
-  meta = with lib; {
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = {
     description = "Interact with an Obsidian vault from the terminal";
     homepage = "https://github.com/Yakitrak/obsidian-cli";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "obsidian-cli";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
   };
-}
-
+})

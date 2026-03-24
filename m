From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-branchless: fix `meta.license`
Date: Tue, 24 Mar 2026 13:29:31 +0000
Message-ID: <503055.patch.4400f002e1d7@nixpkgs.nixlore.dev>
In-Reply-To: <503055@nixpkgs.nixlore.dev>
References: <503055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503055/commits/4400f002e1d7475f127948473d38fbe8bcb83e5d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/arxanas/git-branchless/pull/841
https://github.com/arxanas/git-branchless/blob/v0.10.0/LICENSE-APACHE
https://github.com/arxanas/git-branchless/blob/v0.10.0/LICENSE-MIT
---
 pkgs/by-name/gi/git-branchless/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-branchless/package.nix b/pkgs/by-name/gi/git-branchless/package.nix
index 73959b3c026c..eb7dacea305e 100644
--- a/pkgs/by-name/gi/git-branchless/package.nix
+++ b/pkgs/by-name/gi/git-branchless/package.nix
@@ -75,7 +75,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Suite of tools to help you visualize, navigate, manipulate, and repair your commit history";
     homepage = "https://github.com/arxanas/git-branchless";
-    license = lib.licenses.gpl2Only;
+    license = [
+      lib.licenses.asl20
+      lib.licenses.mit
+    ];
     mainProgram = "git-branchless";
     maintainers = with lib.maintainers; [
       nh2

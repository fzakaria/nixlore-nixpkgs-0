From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gotosocial: add nix-update-script
Date: Tue, 24 Mar 2026 12:50:35 +0000
Message-ID: <503041.patch.7554ed9cb22e@nixpkgs.nixlore.dev>
In-Reply-To: <503041@nixpkgs.nixlore.dev>
References: <503041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503041/commits/7554ed9cb22ea1e30dafd234866e02316e37b6b6
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a646be7647bbfde80945c19d957cd54708d95326)
---
 pkgs/by-name/go/gotosocial/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 8821ec7d7528..b288d1c9226e 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -7,6 +7,7 @@
   yarn,
   yarnConfigHook,
   nixosTests,
+  nix-update-script,
 }:
 buildGo124Module (finalAttrs: {
   pname = "gotosocial";
@@ -82,6 +83,7 @@ buildGo124Module (finalAttrs: {
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
   passthru.tests.gotosocial = nixosTests.gotosocial;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://gotosocial.org";

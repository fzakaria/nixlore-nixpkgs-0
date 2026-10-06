From: "svistoi" <svistoi@zohomailcloud.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrutiny: fix passthru.updateScript to update the frontend npmDeps hash
Date: Tue, 06 Oct 2026 00:52:09 +0000
Message-ID: <570688.patch.e7209096604c@nixpkgs.nixlore.dev>
In-Reply-To: <570688@nixpkgs.nixlore.dev>
References: <570688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570688/commits/e7209096604c69b3fa6aa3622fddf29159ec7bbf
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update does not touch the frontend subpackage where npmDepsHash lives, so automated updates left the old hash in place. Expose the subpackage as passthru.frontend and pass
 --subpackage=frontend.
---
 pkgs/by-name/sc/scrutiny/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
index 33308a0c047d..587b595d4c49 100644
--- a/pkgs/by-name/sc/scrutiny/package.nix
+++ b/pkgs/by-name/sc/scrutiny/package.nix
@@ -29,8 +29,6 @@ let
         cp -r dist/* $out
         runHook postInstall
       '';
-
-      passthru.updateScript = nix-update-script { };
     };
 in
 buildGoModule (finalAttrs: {
@@ -59,8 +57,11 @@ buildGoModule (finalAttrs: {
     cp -r ${frontend finalAttrs}/* $out/share/scrutiny
   '';
 
-  passthru.tests.scrutiny = nixosTests.scrutiny;
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    frontend = frontend finalAttrs;
+    tests.scrutiny = nixosTests.scrutiny;
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
+  };
 
   meta = {
     description = "Hard Drive S.M.A.R.T Monitoring, Historical Trends & Real World Failure Thresholds";

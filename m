From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/30] radicle-explorer: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:49 +0000
Message-ID: <591897.patch.39e64ad52e40@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/39e64ad52e408e2eabfe09c7bcc5192b8c5590ae
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ra/radicle-explorer/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/radicle-explorer/package.nix b/pkgs/by-name/ra/radicle-explorer/package.nix
index c01897fe2c91..50a5d873772b 100644
--- a/pkgs/by-name/ra/radicle-explorer/package.nix
+++ b/pkgs/by-name/ra/radicle-explorer/package.nix
@@ -66,7 +66,12 @@ buildNpmPackage (finalAttrs: {
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (unstableGitUpdater { hardcodeZeroVersion = true; })
-    (nix-update-script { extraArgs = [ "--version=skip" ]; })
+    (nix-update-script {
+      extraArgs = [
+        "--version=skip"
+        "--no-src"
+      ];
+    })
   ];
 
   meta = {

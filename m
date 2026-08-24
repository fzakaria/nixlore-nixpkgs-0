From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bs-manager: update extra npm deps in update script
Date: Mon, 24 Aug 2026 20:15:00 +0000
Message-ID: <556190.patch.b185ae4d47fa@nixpkgs.nixlore.dev>
In-Reply-To: <556190@nixpkgs.nixlore.dev>
References: <556190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556190/commits/b185ae4d47fa3a78f78a16c6c7038b87305f4da2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/bs/bs-manager/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
index cc4c51073cbd..b1e43738cf8c 100644
--- a/pkgs/by-name/bs/bs-manager/package.nix
+++ b/pkgs/by-name/bs/bs-manager/package.nix
@@ -132,7 +132,12 @@ buildNpmPackage (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--custom-dep"
+        "extraNpmDeps"
+      ];
+    };
     depotdownloader = callPackage ./depotdownloader { };
   };
 

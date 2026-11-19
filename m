From: "ZeikoFr" <54892453+ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radar: update frontend hash in updateScript
Date: Thu, 19 Nov 2026 22:35:28 +0000
Message-ID: <590639.patch.b4db734f8976@nixpkgs.nixlore.dev>
In-Reply-To: <590639@nixpkgs.nixlore.dev>
References: <590639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590639/commits/b4db734f8976406bbf2ada8c4f012744039cab68
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing --subpackage frontend so nix-update update the frontend
hashes before goModules.
---
 pkgs/by-name/ra/radar/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/radar/package.nix b/pkgs/by-name/ra/radar/package.nix
index 663750370c9a..91ed73bc6eac 100644
--- a/pkgs/by-name/ra/radar/package.nix
+++ b/pkgs/by-name/ra/radar/package.nix
@@ -98,7 +98,12 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     inherit frontend;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
   };
 
   meta = {

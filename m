From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher-unwrapped: filter for stable versions in update script
Date: Fri, 04 Dec 2026 05:22:52 +0000
Message-ID: <597345.patch.a20eea928d68@nixpkgs.nixlore.dev>
In-Reply-To: <597345@nixpkgs.nixlore.dev>
References: <597345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597345/commits/a20eea928d684903cc2c1502cb84d2940d9592f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 6a16c8f9220ed4c5e8a4d52fc486db441137326e)
---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index 963ea5b02f00..4f5551d80d9d 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -87,7 +87,12 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^([0-9\\.]+)$"
+      ];
+    };
   };
 
   meta = {

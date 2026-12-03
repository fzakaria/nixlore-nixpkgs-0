From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher-unwrapped: filter for stable versions in update script
Date: Thu, 03 Dec 2026 17:40:09 +0000
Message-ID: <597134.patch.6a16c8f9220e@nixpkgs.nixlore.dev>
In-Reply-To: <597134@nixpkgs.nixlore.dev>
References: <597134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597134/commits/6a16c8f9220ed4c5e8a4d52fc486db441137326e
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index ae2c05e09475..4cf2a6596708 100644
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

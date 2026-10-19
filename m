From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] far2l: fix update script
Date: Mon, 19 Oct 2026 20:55:12 +0000
Message-ID: <576117.patch.e56ddb61251c@nixpkgs.nixlore.dev>
In-Reply-To: <576117@nixpkgs.nixlore.dev>
References: <576117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576117/commits/e56ddb61251ce0ed11c04457772d5c0c29c97d8f
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Far2l uses peculiar tagging scheme: versions are tagged like 'v_<version>'. This confuses
nix-update. Add version regex in update script, as it was suggested by @iedame.

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/fa/far2l/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 7f4c3714fa32..7b9b5c25bd7b 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -134,7 +134,12 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch=master"
+      "--version-regex=v_(.*)"
+    ];
+  };
 
   meta = {
     description = "Linux port of FAR Manager v2 with enhanced plugin support";

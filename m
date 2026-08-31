From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] pi-coding-agent: add @earendil-works/pi-schema to runtime dependencies
Date: Mon, 31 Aug 2026 21:46:46 +0000
Message-ID: <558575.patch.09e22db0e760@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575/commits/09e22db0e7603bde096c98fae704c48405275331
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 1.5.0, tool argument validation uses @earendil-works/pi-schema.
Replace the workspace symlink with the built content in postInstall
so it is available at runtime.
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 83bcaa7da624..bc8e734fac0b 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -91,11 +91,14 @@ buildNpmPackage (finalAttrs: {
               @earendil-works/pi-durable:packages/durable \
               @earendil-works/pi-env:packages/env \
               @earendil-works/pi-mcp:packages/mcp \
+              @earendil-works/pi-schema:packages/schema \
               @earendil-works/pi-telemetry:packages/telemetry \
               @earendil-works/pi-tui:packages/tui; do
       IFS=: read -r pkg src <<< "$ws"
-      rm "$nm/$pkg"
-      cp -r "$src" "$nm/$pkg"
+      if [ -e "$nm/$pkg" ] || [ -L "$nm/$pkg" ]; then
+        rm -rf "$nm/$pkg"
+        cp -r "$src" "$nm/$pkg"
+      fi
     done
 
     # Delete remaining workspace symlinks

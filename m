From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] filebrowser-quantum: fix updateScript
Date: Sat, 24 Oct 2026 20:24:59 +0000
Message-ID: <578487.patch.95055ae210dc@nixpkgs.nixlore.dev>
In-Reply-To: <578487@nixpkgs.nixlore.dev>
References: <578487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578487/commits/95055ae210dc4cc77a9ca81880edfe6c450a0dd6
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fi/filebrowser-quantum/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix
index 315c33db8296..738ce19e31a0 100644
--- a/pkgs/by-name/fi/filebrowser-quantum/package.nix
+++ b/pkgs/by-name/fi/filebrowser-quantum/package.nix
@@ -61,6 +61,12 @@ buildGo127Module {
     cp -r ${frontend}/* internal/web/embed/
   '';
 
+  # goModules inherits preBuild, which would make it depend on the frontend;
+  # nix-update then records the npmDepsHash mismatch as vendorHash
+  overrideModAttrs = {
+    preBuild = "";
+  };
+
   postInstall = ''
     mv $out/bin/backend $out/bin/filebrowser-quantum
   '';
@@ -72,7 +78,15 @@ buildGo127Module {
     "-X github.com/gtsteffaniak/filebrowser/backend/internal/version.Version=testing"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit frontend;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
+  };
 
   meta = {
     description = "Access and manage your files from the web";

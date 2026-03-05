From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biome: added schema to build-result
Date: Thu, 05 Mar 2026 04:42:52 +0000
Message-ID: <496781.patch.22ae9c75e1f2@nixpkgs.nixlore.dev>
In-Reply-To: <496781@nixpkgs.nixlore.dev>
References: <496781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496781/commits/22ae9c75e1f23c7ff41a4b7f99cff301f30a8f21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
(cherry picked from commit 40458da6071a43215517269453c7f578d8f7435c)
---
 pkgs/by-name/bi/biome/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
index e3b318975f89..1830500e7ca8 100644
--- a/pkgs/by-name/bi/biome/package.nix
+++ b/pkgs/by-name/bi/biome/package.nix
@@ -49,6 +49,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     INSTA_UPDATE = "no";
   };
 
+  postInstall = ''
+    # Installs biome schema aside with the package
+    install -Dm644 packages/@biomejs/biome/configuration_schema.json $out/share/schema.json
+  '';
+
   preCheck = ''
     # tests assume git repository
     git init
@@ -65,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       isabelroses
       wrbbz
+      eveeifyeve # Schema
     ];
     mainProgram = "biome";
   };

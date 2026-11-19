From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.astro-build.astro-vscode: 2.17.4 -> 2.17.5
Date: Thu, 19 Nov 2026 20:29:02 +0000
Message-ID: <590583.patch.bdeb73c2ca33@nixpkgs.nixlore.dev>
In-Reply-To: <590583@nixpkgs.nixlore.dev>
References: <590583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590583/commits/bdeb73c2ca33d468a3ee2ac52bb09098efd4cb53
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version update publishes a universal extension, so `arch` is no longer needed.
---
 .../astro-build.astro-vscode/default.nix      | 27 +++----------------
 1 file changed, 3 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix
index a682db0ec3d9..71caba4cf388 100644
--- a/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix
@@ -1,33 +1,13 @@
 {
   lib,
-  stdenv,
   vscode-utils,
 }:
-
-let
-  sources = {
-    x86_64-linux = {
-      arch = "linux-x64";
-      hash = "sha256-FoSeTMDSSvkP7uh4nXTjWdAgIhZjuQ9AtzYjQOPJH7Q=";
-    };
-    aarch64-linux = {
-      arch = "linux-arm64";
-      hash = "sha256-JRGWsYoJAzACJDcd/RwpP1F9BAs/DJqcsi1rrLNkO4Y=";
-    };
-    aarch64-darwin = {
-      arch = "darwin-arm64";
-      hash = "sha256-RH9u3fi755jhpQHRF90iYJZGEtG0IGKNp0TsJx+6tGQ=";
-    };
-  };
-  base =
-    sources.${stdenv.hostPlatform.system}
-      or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
-in
 vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = base // {
+  mktplcRef = {
     name = "astro-vscode";
     publisher = "astro-build";
-    version = "2.17.4";
+    version = "2.17.5";
+    hash = "sha256-Et49KN7ZWg3RXaqcMJTrfx3kqTZbnsVa8QFhc5FQjnQ=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/astro-build.astro-vscode/changelog";
@@ -35,7 +15,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=astro-build.astro-vscode";
     homepage = "https://github.com/withastro/language-tools";
     license = lib.licenses.mit;
-    platforms = lib.attrNames sources;
     maintainers = [ ];
   };
 }

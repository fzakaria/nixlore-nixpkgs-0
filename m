From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.redhat.vscode-xml: remove manual throw
Date: Sun, 20 Jul 2025 10:49:00 +0000
Message-ID: <426884.patch.833e029d3c15@nixpkgs.nixlore.dev>
In-Reply-To: <426884@nixpkgs.nixlore.dev>
References: <426884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426884/commits/833e029d3c15b1e8e6b13ce02d88c47a1a039838
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be handled via `meta.platforms` easily. Avoids throwing during
attrpath generation in CI.
---
 .../editors/vscode/extensions/redhat.vscode-xml/default.nix    | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix b/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
index 7748faff86b1..f170c1a44f87 100644
--- a/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
@@ -28,8 +28,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
       name = "vscode-xml";
       version = "0.29.0";
     }
-    // sources.${stdenvNoCC.hostPlatform.system}
-      or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
+    // sources.${stdenvNoCC.hostPlatform.system} or { };
 
   passthru.updateScript = vscode-extension-update-script {
     extraArgs = [

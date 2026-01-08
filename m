From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openbao.ui: Cleanup package
Date: Thu, 08 Jan 2026 08:49:05 +0000
Message-ID: <478004.patch.3b50b8538b07@nixpkgs.nixlore.dev>
In-Reply-To: <478004@nixpkgs.nixlore.dev>
References: <478004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478004/commits/3b50b8538b07d3d046813347a10159f8d7124d1a
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Print yarn error logs
- Run build hooks
- Add meta
---
 pkgs/by-name/op/openbao/ui.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openbao/ui.nix b/pkgs/by-name/op/openbao/ui.nix
index b3f45503edef..cfb8e311e1cd 100644
--- a/pkgs/by-name/op/openbao/ui.nix
+++ b/pkgs/by-name/op/openbao/ui.nix
@@ -27,12 +27,27 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   env.YARN_ENABLE_SCRIPTS = 0;
 
+  preConfigure = ''
+    printYarnErrors() {
+      cat /build/*.log
+    }
+    failureHooks+=(printYarnErrors)
+  '';
+
   postConfigure = ''
     substituteInPlace .ember-cli \
       --replace-fail "../http/web_ui" "$out"
   '';
 
-  buildPhase = "yarn run ember build --environment=production";
+  buildPhase = ''
+    runHook preBuild
+    yarn run ember build --environment=production
+    runHook postBuild
+  '';
 
   dontInstall = true;
+
+  meta = (builtins.removeAttrs openbao.meta [ "mainProgram" ]) // {
+    description = openbao.meta.description + " - web UI";
+  };
 })

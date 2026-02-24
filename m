From: "Matthias Ahouansou" <matthias@ahouansou.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldb_22: fix install
Date: Tue, 24 Feb 2026 20:21:31 +0000
Message-ID: <493774.patch.034613e2bbbd@nixpkgs.nixlore.dev>
In-Reply-To: <493774@nixpkgs.nixlore.dev>
References: <493774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493774/commits/034613e2bbbdd9b46e3bfe12f6914aaf1a857332
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It broke due to the extension package.json being moved to a subdirectory
---
 .../compilers/llvm/common/lldb/default.nix    | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index ac4c4fbacd7f..e146f1d896b8 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -156,15 +156,24 @@ stdenv.mkDerivation (
       fi
     '';
 
-    postInstall = ''
-      wrapProgram $out/bin/lldb --prefix PYTHONPATH : ''${!outputLib}/${python3.sitePackages}/
-
-      # Editor support
-      # vscode:
-      install -D ../tools/${vscodeExt.name}/package.json $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/package.json
-      mkdir -p $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/bin
-      ln -s $out/bin/*${vscodeExt.name} $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/bin
-    '';
+    postInstall =
+      let
+        # Needed after https://github.com/llvm/llvm-project/commit/5f0f0fcd62227fb864203acc1a57e3ebf7a254a3
+        packageJsonPath =
+          if lib.versionAtLeast release_version "22" then
+            "../tools/${vscodeExt.name}/extension/package.json"
+          else
+            "../tools/${vscodeExt.name}/package.json";
+      in
+      ''
+        wrapProgram $out/bin/lldb --prefix PYTHONPATH : ''${!outputLib}/${python3.sitePackages}/
+
+        # Editor support
+        # vscode:
+        install -D ${packageJsonPath} $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/package.json
+        mkdir -p $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/bin
+        ln -s $out/bin/*${vscodeExt.name} $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/bin
+      '';
 
     passthru.vscodeExtName = vscodeExt.name;
     passthru.vscodeExtPublisher = "llvm";

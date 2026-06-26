From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t3code: split into standalone wrapper
Date: Fri, 26 Jun 2026 20:55:54 +0000
Message-ID: <535810.patch.d9af9a431205@nixpkgs.nixlore.dev>
In-Reply-To: <535810@nixpkgs.nixlore.dev>
References: <535810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535810/commits/d9af9a4312052aa9b64522ff4cab50dede5530cf
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t3/t3code/package.nix   | 85 +++++++++++++++++++++++++++-
 pkgs/by-name/t3/t3code/unwrapped.nix | 54 +++---------------
 2 files changed, 91 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index e4079e00f828..6352c9047ff7 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -1 +1,84 @@
-import ./unwrapped.nix
+{
+  lib,
+  callPackage,
+  symlinkJoin,
+  makeBinaryWrapper,
+  enableAzureDevOps ? false,
+  azure-cli,
+  azure-cli-extensions,
+  enableBitbucket ? false,
+  bitbucket-cli,
+  enableClaude ? false,
+  claude-code,
+  enableCodex ? true,
+  codex,
+  enableCursor ? false,
+  code-cursor,
+  enableCursorCli ? false,
+  cursor-cli,
+  enableGitHub ? true,
+  gh,
+  enableGit ? true,
+  git,
+  enableGitLab ? false,
+  glab,
+  enableJujutsu ? false,
+  jujutsu,
+  enableOpencode ? false,
+  opencode,
+  t3code-unwrapped ? callPackage ./unwrapped.nix { },
+}:
+
+let
+  runtimePackages =
+    lib.optionals enableAzureDevOps [
+      (azure-cli.withExtensions [ azure-cli-extensions.azure-devops ])
+    ]
+    ++ lib.optionals enableBitbucket [ bitbucket-cli ]
+    ++ lib.optionals enableClaude [ claude-code ]
+    ++ lib.optionals enableCodex [ codex ]
+    ++ lib.optionals enableCursor [ code-cursor ]
+    ++ lib.optionals enableCursorCli [ cursor-cli ]
+    ++ lib.optionals enableGitHub [ gh ]
+    ++ lib.optionals enableGit [ git ]
+    ++ lib.optionals enableGitLab [ glab ]
+    ++ lib.optionals enableJujutsu [ jujutsu ]
+    ++ lib.optionals enableOpencode [ opencode ];
+
+in
+symlinkJoin {
+  pname = "t3code";
+  inherit (t3code-unwrapped) version;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  paths = [ t3code-unwrapped ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = lib.optionalString (runtimePackages != [ ]) ''
+    for program in "$out/bin"/*; do
+      wrapProgram "$program" \
+        --prefix PATH : "${lib.makeBinPath runtimePackages}"
+    done
+  '';
+
+  passthru = {
+    unwrapped = t3code-unwrapped;
+  }
+  // t3code-unwrapped.passthru;
+
+  meta = {
+    # Manually inherit so that pos works
+    inherit (t3code-unwrapped.meta)
+      description
+      homepage
+      downloadPage
+      changelog
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+}
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 835c397f59ca..eddfbebb6874 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -20,29 +20,6 @@
   pnpmConfigHook,
   pnpmBuildHook,
   cacert,
-  enableAzureDevOps ? false,
-  azure-cli,
-  azure-cli-extensions,
-  enableBitbucket ? false,
-  bitbucket-cli,
-  enableClaude ? false,
-  claude-code,
-  enableCodex ? true,
-  codex,
-  enableCursor ? false,
-  code-cursor,
-  enableCursorCli ? false,
-  cursor-cli,
-  enableGitHub ? true,
-  gh,
-  enableGit ? true,
-  git,
-  enableGitLab ? false,
-  glab,
-  enableJujutsu ? false,
-  jujutsu,
-  enableOpencode ? false,
-  opencode,
 }:
 
 stdenv.mkDerivation (
@@ -57,29 +34,9 @@ stdenv.mkDerivation (
       else
         "assets/prod/black-universal-1024.png";
 
-    runtimePackages =
-      lib.optionals enableAzureDevOps [
-        azure-cli.withExtensions
-        [ azure-cli-extensions.azure-devops ]
-      ]
-      ++ lib.optionals enableBitbucket [ bitbucket-cli ]
-      ++ lib.optionals enableClaude [ claude-code ]
-      ++ lib.optionals enableCodex [ codex ]
-      ++ lib.optionals enableCursor [ code-cursor ]
-      ++ lib.optionals enableCursorCli [ cursor-cli ]
-      ++ lib.optionals enableGitHub [ gh ]
-      ++ lib.optionals enableGit [ git ]
-      ++ lib.optionals enableGitLab [ glab ]
-      ++ lib.optionals enableJujutsu [ jujutsu ]
-      ++ lib.optionals enableOpencode [ opencode ];
-
-    runtimePathWrapperArgs = lib.optionalString (runtimePackages != [ ]) ''
-      \
-        --prefix PATH : ${lib.makeBinPath runtimePackages}
-    '';
   in
   {
-    pname = "t3code";
+    pname = "t3code-unwrapped";
     version = "0.0.28";
     strictDeps = true;
     __structuredAttrs = true;
@@ -182,11 +139,11 @@ stdenv.mkDerivation (
       find "$out"/libexec/t3code -xtype l -delete
 
       makeWrapper ${lib.getExe nodejs} "$out"/bin/t3 \
-        --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs ${runtimePathWrapperArgs}
+        --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs
 
       makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
         --add-flags "$out"/libexec/t3code/apps/desktop \
-        --inherit-argv0 ${runtimePathWrapperArgs}
+        --inherit-argv0
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # node-pty tries to chmod this helper at runtime, but the Nix store is
@@ -236,7 +193,10 @@ stdenv.mkDerivation (
     ];
 
     passthru = {
-      updateScript = nix-update-script { };
+      updateScript = nix-update-script {
+        attrPath = "t3code.unwrapped";
+        extraArgs = [ "--use-github-releases" ];
+      };
     };
 
     meta = {

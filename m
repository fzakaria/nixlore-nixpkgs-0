From: "Hannes" <github@h-h.win>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add bin/prismlauncher on darwin and only wrap the launcher
Date: Sun, 22 Nov 2026 13:28:48 +0000
Message-ID: <591731.patch.75aedb72150c@nixpkgs.nixlore.dev>
In-Reply-To: <591731@nixpkgs.nixlore.dev>
References: <591731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591731/commits/75aedb72150c710aac611f16e2989500c3613387
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prismlauncher/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 7869e8b13d3f..5c63fa2ce748 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -78,13 +78,25 @@ symlinkJoin {
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux kdePackages.qtwayland;
 
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
   postBuild = ''
     # Required for org.gtk.Settings.FileChooser
     gappsWrapperArgsHook
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-
-    wrapQtAppsHook
-  '';
+  ''
+  + (
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        wrapQtApp "$out/Applications/PrismLauncher.app/Contents/MacOS/prismlauncher"
+        mkdir -p "$out/bin"
+        ln -s "$out/Applications/PrismLauncher.app/Contents/MacOS/prismlauncher" "$out/bin/prismlauncher"
+      ''
+    else
+      ''
+        wrapQtAppsHook
+      ''
+  );
 
   qtWrapperArgs =
     let

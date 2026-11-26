From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyne: init at 1.11.4-unstable-2025-10-10
Date: Thu, 26 Nov 2026 12:45:12 +0000
Message-ID: <587907.r6074281925@nixpkgs.nixlore.dev>
In-Reply-To: <587907@nixpkgs.nixlore.dev>
References: <587907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587907#pullrequestreview-6074281925
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs as expected, translations work. Nit and darwin support aside, LGTM! Darwin support can be enabled, here's a quick diff if you want to enable it:

Diff for darwin support
```diff
diff --git a/pkgs/by-name/hy/hyne/package.nix b/pkgs/by-name/hy/hyne/package.nix
index 9d112ef766c4..60160c11657e 100644
--- a/pkgs/by-name/hy/hyne/package.nix
+++ b/pkgs/by-name/hy/hyne/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  makeWrapper,
   nix-update-script,
   qt6,
   zlib,
@@ -31,7 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     qt6.qttools
     qt6.wrapQtAppsHook
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeWrapper ];
 
   buildInputs = [
     qt6.qt5compat
@@ -41,6 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [ (lib.cmakeBool "ENABLE_JP_ENCODING" true) ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications $out/bin
+    mv $out/Hyne.app $out/Applications/
+    makeWrapper $out/Applications/Hyne.app/Contents/MacOS/Hyne $out/bin/Hyne
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version"
@@ -55,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/myst6re/hyne";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ keenanweaver ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "Hyne";
   };
 })
```

Reviewed-by: iedame <iedame@users.noreply.github.com>

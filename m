From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrapFirefox: switch to binary wrapper on macOS
Date: Wed, 08 Jul 2026 04:59:18 +0000
Message-ID: <539466.patch.4c700a0b24f8@nixpkgs.nixlore.dev>
In-Reply-To: <539466@nixpkgs.nixlore.dev>
References: <539466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539466/commits/4c700a0b24f8fb16da3166984fd7789c88fada5b
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/wrapper.nix           | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index baa8f3f93ddf..f09f08c9b8f9 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   makeDesktopItem,
+  makeBinaryWrapper,
   makeWrapper,
   lndir,
   config,
@@ -298,10 +299,11 @@ let
       );
 
       nativeBuildInputs = [
-        makeWrapper
         lndir
         jq
-      ];
+      ]
+      ++ (lib.optional isDarwin makeBinaryWrapper)
+      ++ (lib.optional (!isDarwin) makeWrapper);
       buildInputs = lib.optionals (!isDarwin) [ browser.gtk3 ];
 
       makeWrapperArgs = [
@@ -378,6 +380,7 @@ let
           sourceBinary = "${browser}/${executablePath}";
           libDir = if isDarwin then "${appPath}/Contents/Resources" else "lib/${libName}";
           prefsDir = if isDarwin then "${libDir}/browser/defaults/preferences" else "${libDir}/defaults/pref";
+          wrapperCommand = if isDarwin then "makeBinaryWrapper" else "makeWrapper";
         in
         ''
           if [ ! -x "${sourceBinary}" ]
@@ -491,7 +494,7 @@ let
         + ''
           concatTo makeWrapperArgs oldWrapperArgs
 
-          makeWrapper "$oldExe" "$out/${finalBinaryPath}" "''${makeWrapperArgs[@]}"
+          ${wrapperCommand} "$oldExe" "$out/${finalBinaryPath}" "''${makeWrapperArgs[@]}"
 
           #############################
           #                           #
@@ -584,7 +587,7 @@ let
         ''
         + lib.optionalString isDarwin ''
           mkdir -p "$out/bin"
-          makeWrapper "$out/${executablePath}" "$out/bin/${launcherName}"
+          ${wrapperCommand} "$out/${executablePath}" "$out/bin/${launcherName}"
         '';
 
       preferLocalBuild = true;

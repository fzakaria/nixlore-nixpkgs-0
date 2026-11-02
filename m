From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: split makeWrapperArgs of buildDotnetModule properly
Date: Mon, 02 Nov 2026 21:49:21 +0000
Message-ID: <582426.patch.e2e1dbafec1b@nixpkgs.nixlore.dev>
In-Reply-To: <582426@nixpkgs.nixlore.dev>
References: <582426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582426/commits/e2e1dbafec1b8d3666fd0c25b5228ac18973a415
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blendfarm/package.nix         |  7 ++++++-
 pkgs/by-name/bo/boogie/package.nix            |  5 ++++-
 pkgs/by-name/da/dafny/package.nix             | 13 +++++++------
 .../gi/git-credential-manager/package.nix     | 19 ++++++++++---------
 pkgs/by-name/im/immichframe/package.nix       |  3 ++-
 pkgs/by-name/lu/lubelogger/package.nix        |  4 +++-
 pkgs/by-name/ne/nexusmods-app/package.nix     |  5 ++++-
 pkgs/by-name/re/recyclarr/package.nix         | 13 +++++++------
 pkgs/by-name/ry/ryubing/package.nix           |  4 +++-
 9 files changed, 46 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/bl/blendfarm/package.nix b/pkgs/by-name/bl/blendfarm/package.nix
index a96e67f8f949..10c71e0d4693 100644
--- a/pkgs/by-name/bl/blendfarm/package.nix
+++ b/pkgs/by-name/bl/blendfarm/package.nix
@@ -119,7 +119,12 @@ buildDotnetModule rec {
     pcre2
     xz
   ];
-  makeWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${libPath}" ];
+  makeWrapperArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    libPath
+  ];
 
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index ce0da5b7131f..13aa8ef24996 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -28,7 +28,10 @@ buildDotnetModule rec {
   executables = [ "BoogieDriver" ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${z3}/bin"
+    "--prefix"
+    "PATH"
+    ":"
+    "${z3}/bin"
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/da/dafny/package.nix b/pkgs/by-name/da/dafny/package.nix
index a2a2719c161d..5132eb839588 100644
--- a/pkgs/by-name/da/dafny/package.nix
+++ b/pkgs/by-name/da/dafny/package.nix
@@ -80,12 +80,13 @@ buildDotnetModule rec {
 
   # Help Dafny find z3 and dotnet SDK (needed for dafny run)
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        z3
-        dotnet-sdk
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      z3
+      dotnet-sdk
+    ])
   ];
 
   postFixup = ''
diff --git a/pkgs/by-name/gi/git-credential-manager/package.nix b/pkgs/by-name/gi/git-credential-manager/package.nix
index bcefa224c2cd..7db9b0742277 100644
--- a/pkgs/by-name/gi/git-credential-manager/package.nix
+++ b/pkgs/by-name/gi/git-credential-manager/package.nix
@@ -36,15 +36,16 @@ buildDotnetModule rec {
 
   runtimeDeps = lib.optional withLibsecretSupport libsecret;
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath (
-        [ git ]
-        ++ lib.optionals withGpgSupport [
-          gnupg
-          pass
-        ]
-      )
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath (
+      [ git ]
+      ++ lib.optionals withGpgSupport [
+        gnupg
+        pass
+      ]
+    ))
     "--inherit-argv0"
   ];
 
diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
index d60083bc660a..58cad3511544 100644
--- a/pkgs/by-name/im/immichframe/package.nix
+++ b/pkgs/by-name/im/immichframe/package.nix
@@ -48,7 +48,8 @@ buildDotnetModule (finalAttrs: {
   '';
 
   makeWrapperArgs = [
-    "--chdir ${placeholder "out"}/lib/immichframe"
+    "--chdir"
+    "${placeholder "out"}/lib/immichframe"
   ];
 
   passthru = {
diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 84fa2e30c17c..97ec5f5f3d81 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -24,7 +24,9 @@ buildDotnetModule rec {
   dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
 
   makeWrapperArgs = [
-    "--set DOTNET_WEBROOT ${placeholder "out"}/lib/lubelogger/wwwroot"
+    "--set"
+    "DOTNET_WEBROOT"
+    "${placeholder "out"}/lib/lubelogger/wwwroot"
   ];
 
   executables = [ "CarCareTracker" ]; # This wraps "$out/lib/$pname/foo" to `$out/bin/foo`.
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index a5a76dee9e55..69a9f9525014 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -77,7 +77,10 @@ buildDotnetModule (finalAttrs: {
   '';
 
   makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath finalAttrs.runtimeInputs)
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index c733f639675e..c8e04fe2796e 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -46,12 +46,13 @@ buildDotnetModule (finalAttrs: {
 
   executables = [ "recyclarr" ];
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        git
-        openssl
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      git
+      openssl
+    ])
   ];
 
   passthru = {
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 76ce3417e3c2..6ddb5b2a379c 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -102,7 +102,9 @@ buildDotnetModule rec {
 
   makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
     # Without this Ryujinx fails to start on wayland. See https://github.com/Ryujinx/Ryujinx/issues/2714
-    "--set SDL_VIDEODRIVER x11"
+    "--set"
+    "SDL_VIDEODRIVER"
+    "x11"
   ];
 
   preInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

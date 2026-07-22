From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyd: add updateScript and do some housekeeping
Date: Wed, 22 Jul 2026 15:30:36 +0000
Message-ID: <544593.patch.23991ae32b0e@nixpkgs.nixlore.dev>
In-Reply-To: <544593@nixpkgs.nixlore.dev>
References: <544593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544593/commits/23991ae32b0e0949f15d6f6190e22b12fd5072cd
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an updateScript to automate the update of the package for the
maintainer.
I also updated the package to use the `finalAttrs` logic for the package
itself and not only the appMap.
Added the `__structuredAttrs` and `strictDeps` attributes.
Replaced `rev` with `tag` in the `src` attribute.
Put install check config bellow the install phase.
Added a changelog link to the release page on github of the project.
---
 pkgs/by-name/ke/keyd/package.nix | 81 +++++++++++++++++---------------
 1 file changed, 42 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ke/keyd/package.nix b/pkgs/by-name/ke/keyd/package.nix
index 57283ccebad9..313cfa130fb6 100644
--- a/pkgs/by-name/ke/keyd/package.nix
+++ b/pkgs/by-name/ke/keyd/package.nix
@@ -4,49 +4,24 @@
   fetchFromGitHub,
   runtimeShell,
   python3Packages,
-  nixosTests,
   versionCheckHook,
+  nixosTests,
+  nix-update-script,
 }:
-let
+stdenv.mkDerivation (finalAttrs: {
+  pname = "keyd";
   version = "2.6.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "rvaiya";
     repo = "keyd";
-    rev = "v" + version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-l7yjGpicX1ly4UwF7gcOTaaHPRnxVUMwZkH70NDLL5M=";
   };
 
-  appMap = python3Packages.buildPythonApplication (finalAttrs: {
-    pname = "keyd-application-mapper";
-    inherit version src;
-    pyproject = false;
-
-    postPatch = ''
-      substituteInPlace scripts/${finalAttrs.pname} \
-        --replace-fail /bin/sh ${runtimeShell}
-    '';
-
-    propagatedBuildInputs = with python3Packages; [
-      python-xlib
-      pygobject3.out
-      dbus-python.out
-    ];
-
-    dontBuild = true;
-
-    installPhase = ''
-      install -Dm555 -t $out/bin scripts/${finalAttrs.pname}
-    '';
-
-    meta.mainProgram = "keyd-application-mapper";
-  });
-
-in
-stdenv.mkDerivation {
-  pname = "keyd";
-  inherit version src;
-
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail /usr/local ""
@@ -57,24 +32,52 @@ stdenv.mkDerivation {
 
   installFlags = [ "DESTDIR=${placeholder "out"}" ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
   enableParallelBuilding = true;
 
   postInstall = ''
-    ln -sf ${lib.getExe appMap} $out/bin/${appMap.pname}
+    ln -sf ${lib.getExe finalAttrs.passthru.appMap} $out/bin/${finalAttrs.passthru.appMap.pname}
     rm -rf $out/etc
   '';
 
-  passthru.tests.keyd = nixosTests.keyd;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    tests.keyd = nixosTests.keyd;
+    updateScript = nix-update-script { };
+    appMap = python3Packages.buildPythonApplication (finalAttrsApp: {
+      pname = "keyd-application-mapper";
+      inherit (finalAttrs) version src;
+      pyproject = false;
+
+      postPatch = ''
+        substituteInPlace scripts/${finalAttrsApp.pname} \
+          --replace-fail /bin/sh ${runtimeShell}
+      '';
+
+      propagatedBuildInputs = with python3Packages; [
+        python-xlib
+        pygobject3.out
+        dbus-python.out
+      ];
+
+      dontBuild = true;
+
+      installPhase = ''
+        install -Dm555 -t $out/bin scripts/${finalAttrsApp.pname}
+      '';
+
+      meta.mainProgram = "keyd-application-mapper";
+    });
+  };
 
   meta = {
     description = "Key remapping daemon for Linux";
     homepage = "https://github.com/rvaiya/keyd";
+    changelog = "https://github.com/rvaiya/keyd/blob/master/docs/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "keyd";
     maintainers = with lib.maintainers; [ alfarel ];
     platforms = lib.platforms.linux;
   };
-}
+})

From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nrfutil: install shell completion
Date: Sat, 06 Sep 2025 13:47:51 +0000
Message-ID: <440671.patch.631d512b6fde@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671/commits/631d512b6fde779359bf67f7402f49cb7625a192
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfutil/package.nix | 119 ++++++++++++++++------------
 1 file changed, 68 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
index 7d7059fead0f..0001d94b374c 100644
--- a/pkgs/by-name/nr/nrfutil/package.nix
+++ b/pkgs/by-name/nr/nrfutil/package.nix
@@ -12,6 +12,7 @@
   autoPatchelfHook,
   versionCheckHook,
   makeWrapper,
+  installShellFiles,
 
   symlinkJoin,
   extensions ? [ ],
@@ -36,55 +37,64 @@ let
     ];
   };
 
-  packages = map (
-    name:
-    let
-      package = platformSources.packages.${name};
-    in
-    stdenvNoCC.mkDerivation (finalAttrs: {
-      pname = name;
-      inherit (package) version;
-
-      src = fetchurl {
-        url = "https://files.nordicsemi.com/artifactory/swtools/external/nrfutil/packages/${name}/${name}-${platformSources.triplet}-${package.version}.tar.gz";
-        inherit (package) hash;
-      };
-
-      nativeBuildInputs = [
-        autoPatchelfHook
-      ];
-
-      buildInputs = [
-        xz
-        zlib
-        libusb1
-        gcc.cc.lib
-        segger-jlink-headless
-      ];
-
-      dontConfigure = true;
-      dontBuild = true;
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p $out
-        mv data/* $out/
-
-        runHook postInstall
-      '';
-
-      doInstallCheck = true;
-      nativeInstallCheckInputs = [
-        versionCheckHook
-      ];
-      versionCheckProgramArg = "--version";
-
-      meta = sharedMeta // {
-        mainProgram = name;
-      };
-    })
-  ) ([ "nrfutil" ] ++ extensions);
+  packages =
+    map
+      (
+        name:
+        let
+          package = platformSources.packages.${name};
+        in
+        stdenvNoCC.mkDerivation (finalAttrs: {
+          pname = name;
+          inherit (package) version;
+
+          src = fetchurl {
+            url = "https://files.nordicsemi.com/artifactory/swtools/external/nrfutil/packages/${name}/${name}-${platformSources.triplet}-${package.version}.tar.gz";
+            inherit (package) hash;
+          };
+
+          nativeBuildInputs = [
+            autoPatchelfHook
+          ];
+
+          buildInputs = [
+            xz
+            zlib
+            libusb1
+            gcc.cc.lib
+            segger-jlink-headless
+          ];
+
+          dontConfigure = true;
+          dontBuild = true;
+
+          installPhase = ''
+            runHook preInstall
+
+            mkdir -p $out
+            mv data/* $out/
+
+            runHook postInstall
+          '';
+
+          doInstallCheck = true;
+          nativeInstallCheckInputs = [
+            versionCheckHook
+          ];
+          versionCheckProgramArg = "--version";
+
+          meta = sharedMeta // {
+            mainProgram = name;
+          };
+        })
+      )
+      (
+        [
+          "nrfutil"
+          "nrfutil-completion"
+        ]
+        ++ extensions
+      );
 
 in
 symlinkJoin {
@@ -93,7 +103,10 @@ symlinkJoin {
 
   paths = packages;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
   postBuild =
     let
@@ -118,7 +131,11 @@ symlinkJoin {
       );
     in
     ''
-      wrapProgram $out/bin/nrfutil ${wrapProgramArgs}
+      wrapProgram "$out"/bin/nrfutil ${wrapProgramArgs}
+
+      installShellCompletion --cmd nrfutil \
+        --bash $(realpath "$out"/share/nrfutil-completion/scripts/bash/setup.bash) \
+        --zsh $(realpath "$out"/share/nrfutil-completion/scripts/zsh/_nrfutil)
     '';
 
   passthru = {

From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] steam,heroic,umu-launcher: drop Darwin runtime env export
Date: Sat, 14 Mar 2026 20:40:29 +0000
Message-ID: <499915.patch.73981cb14c6e@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915/commits/73981cb14c6ed4528dcdfc182e9a237f9fee6641
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heroic/package.nix       | 32 ++++++++++-------
 pkgs/by-name/st/steam/darwin.nix         |  4 ---
 pkgs/by-name/um/umu-launcher/package.nix | 46 +++++++++++++-----------
 3 files changed, 45 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index 4884a733ecd1..3df5f6f31ee5 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -1,24 +1,30 @@
 {
+  stdenv,
   steam,
   heroic-unwrapped,
   extraPkgs ? pkgs: [ ],
   extraLibraries ? pkgs: [ ],
 }:
 
-steam.buildRuntimeEnv {
-  pname = "heroic";
-  inherit (heroic-unwrapped) version meta;
+if stdenv.hostPlatform.isLinux then
+  steam.buildRuntimeEnv {
+    pname = "heroic";
+    inherit (heroic-unwrapped) version meta;
 
-  runScript = "heroic";
+    runScript = "heroic";
 
-  extraPkgs = pkgs: [ heroic-unwrapped ] ++ extraPkgs pkgs;
-  inherit extraLibraries;
+    extraPkgs = pkgs: [ heroic-unwrapped ] ++ extraPkgs pkgs;
+    inherit extraLibraries;
 
-  extraInstallCommands = ''
-    mkdir -p $out/share
-    ln -s ${heroic-unwrapped}/share/applications $out/share
-    ln -s ${heroic-unwrapped}/share/icons $out/share
-  '';
+    extraInstallCommands = ''
+      mkdir -p $out/share
+      ln -s ${heroic-unwrapped}/share/applications $out/share
+      ln -s ${heroic-unwrapped}/share/icons $out/share
+    '';
 
-  privateTmp = false;
-}
+    privateTmp = false;
+  }
+else
+  heroic-unwrapped.overrideAttrs {
+    pname = "heroic";
+  }
diff --git a/pkgs/by-name/st/steam/darwin.nix b/pkgs/by-name/st/steam/darwin.nix
index 0362019a10bc..39891c42e5e5 100644
--- a/pkgs/by-name/st/steam/darwin.nix
+++ b/pkgs/by-name/st/steam/darwin.nix
@@ -22,8 +22,4 @@ stdenvNoCC.mkDerivation {
 
     runHook postInstall
   '';
-
-  passthru = {
-    buildRuntimeEnv = callPackage ./runtime-env.nix { };
-  };
 }
diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
index 6fcdd81b0036..ee9f0de6ffd3 100644
--- a/pkgs/by-name/um/umu-launcher/package.nix
+++ b/pkgs/by-name/um/umu-launcher/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   steam,
   umu-launcher-unwrapped,
   extraPkgs ? pkgs: [ ],
@@ -7,27 +8,32 @@
   extraProfile ? "", # string to append to shell profile
   extraEnv ? { }, # Environment variables to include in shell profile
 }:
-steam.buildRuntimeEnv {
-  pname = "umu-launcher";
-  inherit (umu-launcher-unwrapped) version meta;
+if stdenv.hostPlatform.isLinux then
+  steam.buildRuntimeEnv {
+    pname = "umu-launcher";
+    inherit (umu-launcher-unwrapped) version meta;
 
-  extraPkgs = pkgs: [ umu-launcher-unwrapped ] ++ extraPkgs pkgs;
-  inherit
-    extraLibraries
-    extraProfile
-    extraEnv
-    ;
+    extraPkgs = pkgs: [ umu-launcher-unwrapped ] ++ extraPkgs pkgs;
+    inherit
+      extraLibraries
+      extraProfile
+      extraEnv
+      ;
 
-  executableName = umu-launcher-unwrapped.meta.mainProgram;
-  runScript = lib.getExe umu-launcher-unwrapped;
+    executableName = umu-launcher-unwrapped.meta.mainProgram;
+    runScript = lib.getExe umu-launcher-unwrapped;
 
-  # Legendary spawns UMU, doesn't wait for it to exit,
-  # and immediately exits itself. This makes it so we can't
-  # die with parent, because parent is already dead.
-  dieWithParent = false;
+    # Legendary spawns UMU, doesn't wait for it to exit,
+    # and immediately exits itself. This makes it so we can't
+    # die with parent, because parent is already dead.
+    dieWithParent = false;
 
-  extraInstallCommands = ''
-    ln -s ${umu-launcher-unwrapped}/lib $out/lib
-    ln -s ${umu-launcher-unwrapped}/share $out/share
-  '';
-}
+    extraInstallCommands = ''
+      ln -s ${umu-launcher-unwrapped}/lib $out/lib
+      ln -s ${umu-launcher-unwrapped}/share $out/share
+    '';
+  }
+else
+  umu-launcher-unwrapped.overrideAttrs {
+    pname = "umu-launcher";
+  }

From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] umu-launcher: actually pull the dependencies from Steam fhsenv
Date: Sat, 26 Jul 2025 21:08:01 +0000
Message-ID: <428704.patch.16ab614a495c@nixpkgs.nixlore.dev>
In-Reply-To: <428704@nixpkgs.nixlore.dev>
References: <428704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428704/commits/16ab614a495c0f6b49591b063f04d1bd0ca3ef5e
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam/package.nix        | 78 +++++++++++-------------
 pkgs/by-name/um/umu-launcher/package.nix | 28 +++------
 2 files changed, 43 insertions(+), 63 deletions(-)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 57af5f00af64..d43c707ae946 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -13,21 +13,14 @@
   privateTmp ? true, # if the steam bubblewrap should isolate /tmp
 }:
 let
-  steamEnv =
+  makeSteamEnv =
     {
-      name,
-      runScript,
-      passthru ? { },
-      meta ? { },
-    }:
-    buildFHSEnv {
-      inherit
-        name
-        runScript
-        passthru
-        meta
-        privateTmp
-        ;
+      package ? null,
+      ...
+    }@args:
+    buildFHSEnv (
+      (builtins.removeAttrs args ["package"]) // {
+      inherit privateTmp;
 
       multiArch = true;
       includeClosures = true;
@@ -37,7 +30,7 @@ let
         pkgs:
         with pkgs;
         [
-          steam-unwrapped
+          package
 
           bash
           coreutils
@@ -86,10 +79,6 @@ let
         ]
         ++ extraLibraries pkgs;
 
-      extraInstallCommands = lib.optionalString (steam-unwrapped != null) ''
-        ln -s ${steam-unwrapped}/share $out/share
-      '';
-
       profile = ''
         # prevents log spam from SteamRT GTK trying to load host GIO modules
         unset GIO_EXTRA_MODULES
@@ -135,39 +124,42 @@ let
         "--bind-try /tmp/dumps /tmp/dumps"
       ]
       ++ extraBwrapArgs;
-    };
+    });
 in
-steamEnv {
-  name = "steam";
+makeSteamEnv {
+  pname = "steam";
+  inherit (steam-unwrapped) version meta;
+  package = steam-unwrapped;
 
   runScript = writeShellScript "steam-wrapped" ''
     exec steam ${extraArgs} "$@"
   '';
 
-  passthru.run = steamEnv {
-    name = "steam-run";
-
-    runScript = writeShellScript "steam-run" ''
-      if [ $# -eq 0 ]; then
-        echo "Usage: steam-run command-to-run args..." >&2
-        exit 1
-      fi
+  extraInstallCommands = ''
+    ln -s ${steam-unwrapped}/share $out/share
+  '';
 
-      exec "$@"
-    '';
+  passthru = {
+    inherit makeSteamEnv;
 
-    meta = (steam-unwrapped.meta or { }) // {
-      description = "Run commands in the same FHS environment that is used for Steam";
-      mainProgram = "steam-run";
+    run = makeSteamEnv {
       name = "steam-run";
-      # steam-run itself is just a script that lives in nixpkgs (which is licensed under MIT).
-      # steam is a dependency and already unfree, so normal steam-run will not install without
-      # allowing unfree packages or appropriate `allowUnfreePredicate` rules.
-      license = lib.licenses.mit;
-    };
-  };
 
-  meta = (steam-unwrapped.meta or { }) // {
-    description = "Steam dependencies (dummy package, do not use)";
+      runScript = writeShellScript "steam-run" ''
+        if [ $# -eq 0 ]; then
+          echo "Usage: steam-run command-to-run args..." >&2
+          exit 1
+        fi
+
+        exec "$@"
+      '';
+
+      meta = {
+        description = "Run commands in the same FHS environment that is used for Steam";
+        mainProgram = "steam-run";
+        name = "steam-run";
+        license = lib.licenses.mit;
+      };
+    };
   };
 }
diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
index 8c1c23d66d8e..4a6896c4bfa8 100644
--- a/pkgs/by-name/um/umu-launcher/package.nix
+++ b/pkgs/by-name/um/umu-launcher/package.nix
@@ -1,5 +1,4 @@
 {
-  buildFHSEnv,
   lib,
   steam,
   umu-launcher-unwrapped,
@@ -7,27 +6,22 @@
   extraLibraries ? pkgs: [ ],
   extraProfile ? "", # string to append to shell profile
   extraEnv ? { }, # Environment variables to include in shell profile
-  withMultiArch ? true, # Many Wine games need 32-bit libraries.
 }:
 let
   # Steam is not a dependency, but we re-use some of its implementation
   steam' = steam.override {
-    inherit extraEnv extraProfile;
+    inherit
+      extraEnv
+      extraLibraries
+      extraPkgs
+      extraProfile
+    ;
   };
 in
-buildFHSEnv {
+steam'.makeSteamEnv {
   pname = "umu-launcher";
   inherit (umu-launcher-unwrapped) version meta;
-
-  targetPkgs =
-    pkgs:
-    [
-      # Use umu-launcher-unwrapped from the package args, to support overriding
-      umu-launcher-unwrapped
-    ]
-    ++ extraPkgs pkgs;
-  multiPkgs = extraLibraries;
-  multiArch = withMultiArch;
+  package = umu-launcher-unwrapped;
 
   executableName = umu-launcher-unwrapped.meta.mainProgram;
   runScript = lib.getExe umu-launcher-unwrapped;
@@ -41,10 +35,4 @@ buildFHSEnv {
     ln -s ${umu-launcher-unwrapped}/lib $out/lib
     ln -s ${umu-launcher-unwrapped}/share $out/share
   '';
-
-  # For umu & proton, we need roughly the same environment as Steam.
-  # For simplicity, we use Steam's `profile` implementation.
-  # See https://github.com/NixOS/nixpkgs/pull/381047
-  # And https://github.com/NixOS/nixpkgs/issues/297662#issuecomment-2647656699
-  inherit (steam'.args) profile;
 }

From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add darwin support
Date: Sat, 07 Nov 2026 19:50:11 +0000
Message-ID: <584663.patch.cc4f0620194f@nixpkgs.nixlore.dev>
In-Reply-To: <584663@nixpkgs.nixlore.dev>
References: <584663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584663/commits/cc4f0620194f380eba471283ded02c40d4d3e719
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam/darwin.nix  |  61 ++++++++++++++
 pkgs/by-name/st/steam/package.nix | 133 ++++++++++++++++--------------
 pkgs/by-name/st/steam/update.py   |  73 ++++++++++++++++
 3 files changed, 203 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/st/steam/darwin.nix
 create mode 100755 pkgs/by-name/st/steam/update.py

diff --git a/pkgs/by-name/st/steam/darwin.nix b/pkgs/by-name/st/steam/darwin.nix
new file mode 100644
index 000000000000..42cc5bc93165
--- /dev/null
+++ b/pkgs/by-name/st/steam/darwin.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "steam";
+  version = "6.1";
+
+  src = fetchurl {
+    url = "https://client-update.fastly.steamstatic.com/appdmg_osx.zip.984652b88a9737e3f4e77c656d9ffa67d5042c2c";
+    hash = "sha256-i/TOi0vLxQ9kKYjJVVWfYF56h3NyEW56Kz/RNVAEvts=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  dontFixup = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    unzip -qq "$src"
+    tar -xzf SteamMacBootstrapper.tar.gz
+    find . -name '._*' -delete
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R Steam.app "$out/Applications/"
+
+    makeWrapper "$out/Applications/Steam.app/Contents/MacOS/steam_osx" "$out/bin/steam"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.py;
+
+  meta = {
+    description = "Digital distribution platform";
+    longDescription = ''
+      Steam is a video game digital distribution service and storefront from Valve.
+    '';
+    homepage = "https://store.steampowered.com/";
+    license = lib.licenses.unfreeRedistributable;
+    teams = with lib.teams; [ steam ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "steam";
+    mainDarwinApp = "Steam.app";
+  };
+})
diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 37c21ea98dab..aa01af449a40 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  stdenv,
+  callPackage,
   steam-unwrapped,
   buildFHSEnv,
   writeShellScript,
@@ -142,68 +144,71 @@ let
       }
     );
 in
-buildRuntimeEnv {
-  pname = "steam";
-  inherit (steam-unwrapped) version meta;
-
-  extraPkgs = pkgs: [ steam-unwrapped ] ++ extraPkgs pkgs;
-  inherit
-    extraLibraries
-    extraProfile
-    extraPreBwrapCmds
-    extraBwrapArgs
-    extraEnv
-    privateTmp
-    ;
-
-  runScript = writeShellScript "steam-wrapped" ''
-    exec steam ${extraArgs} "$@"
-  '';
-
-  extraInstallCommands = ''
-    ln -s ${steam-unwrapped}/share $out/share
-  '';
-
-  passthru =
-    let
-      makeSteamRun =
-        package:
-        buildRuntimeEnv {
-          inherit (steam-unwrapped) version;
-          pname = "steam-run";
-
-          extraPkgs = pkgs: package ++ extraPkgs pkgs;
-
-          inherit
-            extraLibraries
-            extraProfile
-            extraPreBwrapCmds
-            extraBwrapArgs
-            extraEnv
-            privateTmp
-            ;
-
-          runScript = writeShellScript "steam-run" ''
-            if [ $# -eq 0 ]; then
-              echo "Usage: steam-run command-to-run args..." >&2
-              exit 1
-            fi
-
-            exec "$@"
-          '';
-
-          meta = {
-            description = "Run commands in the same FHS environment that is used for Steam";
-            mainProgram = "steam-run";
-            name = "steam-run";
-            license = lib.licenses.mit;
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix { }
+else
+  buildRuntimeEnv {
+    pname = "steam";
+    inherit (steam-unwrapped) version meta;
+
+    extraPkgs = pkgs: [ steam-unwrapped ] ++ extraPkgs pkgs;
+    inherit
+      extraLibraries
+      extraProfile
+      extraPreBwrapCmds
+      extraBwrapArgs
+      extraEnv
+      privateTmp
+      ;
+
+    runScript = writeShellScript "steam-wrapped" ''
+      exec steam ${extraArgs} "$@"
+    '';
+
+    extraInstallCommands = ''
+      ln -s ${steam-unwrapped}/share $out/share
+    '';
+
+    passthru =
+      let
+        makeSteamRun =
+          package:
+          buildRuntimeEnv {
+            inherit (steam-unwrapped) version;
+            pname = "steam-run";
+
+            extraPkgs = pkgs: package ++ extraPkgs pkgs;
+
+            inherit
+              extraLibraries
+              extraProfile
+              extraPreBwrapCmds
+              extraBwrapArgs
+              extraEnv
+              privateTmp
+              ;
+
+            runScript = writeShellScript "steam-run" ''
+              if [ $# -eq 0 ]; then
+                echo "Usage: steam-run command-to-run args..." >&2
+                exit 1
+              fi
+
+              exec "$@"
+            '';
+
+            meta = {
+              description = "Run commands in the same FHS environment that is used for Steam";
+              mainProgram = "steam-run";
+              name = "steam-run";
+              license = lib.licenses.mit;
+            };
           };
-        };
-    in
-    {
-      inherit buildRuntimeEnv;
-
-      run = makeSteamRun [ steam-unwrapped ];
-      run-free = makeSteamRun [ ];
-    };
-}
+      in
+      {
+        inherit buildRuntimeEnv;
+
+        run = makeSteamRun [ steam-unwrapped ];
+        run-free = makeSteamRun [ ];
+      };
+  }
diff --git a/pkgs/by-name/st/steam/update.py b/pkgs/by-name/st/steam/update.py
new file mode 100755
index 000000000000..dcaa57b4c678
--- /dev/null
+++ b/pkgs/by-name/st/steam/update.py
@@ -0,0 +1,73 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure --keep NIX_PATH -i python3 -p common-updater-scripts nix "python3.withPackages (ps: [ ps.vdf ])" cacert
+
+import base64
+import io
+import subprocess
+import urllib.parse
+import urllib.request
+import zipfile
+
+import vdf
+
+DARWIN_DOWNLOAD = "https://client-update.fastly.steamstatic.com/"
+DARWIN_MANIFEST = urllib.parse.urljoin(DARWIN_DOWNLOAD, "steam_client_osx")
+
+
+def nix_eval(system, attr):
+    return subprocess.run(
+        [
+            "nix-instantiate",
+            "--eval",
+            "--raw",
+            "--argstr",
+            "system",
+            system,
+            "-A",
+            f"steam.{attr}",
+        ],
+        check=True,
+        capture_output=True,
+        text=True,
+    ).stdout.strip()
+
+
+def update_source_version(version, hash, system, url=None):
+    args = [
+        "update-source-version",
+        "steam",
+        version,
+        hash,
+        f"--system={system}",
+        "--ignore-same-version",
+    ]
+    if url is not None:
+        args.append(url)
+    subprocess.run(args, check=True)
+
+
+manifest = vdf.loads(urllib.request.urlopen(DARWIN_MANIFEST).read().decode())
+appdmg = manifest["osx"]["appdmg_osx"]
+url = urllib.parse.urljoin(DARWIN_DOWNLOAD, appdmg["file"])
+hash = "sha256-" + base64.b64encode(bytes.fromhex(appdmg["sha2"])).decode()
+
+current_url = nix_eval("aarch64-darwin", "src.url")
+if current_url == url and nix_eval("aarch64-darwin", "src.drvAttrs.outputHash") == hash:
+    version = nix_eval("aarch64-darwin", "version")
+    print(f"steam Darwin is already at bootstrap {version}")
+else:
+    archive = urllib.request.urlopen(url).read()
+    version = (
+        zipfile.ZipFile(io.BytesIO(archive))
+        .read("SteamMacBootstrapper.version")
+        .decode()
+        .strip()
+    )
+
+    update_source_version(
+        version,
+        hash,
+        "aarch64-darwin",
+        url if current_url != url else None,
+    )
+    print(f"Updated steam Darwin to bootstrap {version}")

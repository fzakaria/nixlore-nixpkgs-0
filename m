From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/fetchFromRNS: init
Date: Sat, 13 Jun 2026 06:51:27 +0000
Message-ID: <531260.patch.c97643da36a7@nixpkgs.nixlore.dev>
In-Reply-To: <531260@nixpkgs.nixlore.dev>
References: <531260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531260/commits/c97643da36a7a7d9eeae82ecc6508c425cc8b7f8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Aaron Bieber <aaron@bolddaemon.com>
---
 pkgs/build-support/fetchrns/default.nix | 64 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/build-support/fetchrns/default.nix

diff --git a/pkgs/build-support/fetchrns/default.nix b/pkgs/build-support/fetchrns/default.nix
new file mode 100644
index 000000000000..e5da28b8b170
--- /dev/null
+++ b/pkgs/build-support/fetchrns/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchgit,
+  python3Packages,
+  formats,
+  writableTmpDirAsHomeHook,
+}:
+lib.makeOverridable (
+  {
+    rnsdConfig ? {
+      reticulum = {
+        enable_transport = true;
+      };
+      interfaces = {
+        "local" = {
+          type = "TCPClientInterface";
+          enabled = true;
+          target_host = "127.0.0.1";
+          target_port = "4242";
+        };
+      };
+    },
+    execRnpath ? false,
+    ...
+  }@args:
+  fetchgit (
+    {
+      preFetch =
+        let
+          settingsFormat = formats.configobj { };
+
+          buildConfig = ''
+            install -D -m 600 ${settingsFormat.generate "rnsd-config" rnsdConfig} $PWD/.config/reticulum/config
+          '';
+
+          exportConfig = ''
+            RNS_CONFIG=$PWD/.config/reticulum
+            export RNS_CONFIG
+          '';
+
+          runRnpath = ''
+            hash="''${url#rns://}"
+            hash="''${hash%%/*}"
+
+            rnpath --config $PWD/.config/reticulum "$hash" --verbose
+          '';
+        in
+        buildConfig + exportConfig + (lib.optionalString execRnpath runRnpath);
+
+      nativeBuildInputs =
+        with python3Packages;
+        [
+          rns
+        ]
+        ++ lib.optionals execRnpath [
+          writableTmpDirAsHomeHook
+        ];
+    }
+    // removeAttrs args [
+      "rnsdConfig"
+      "execRnpath"
+    ]
+  )
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d9e5f3d717f..96e01b42fdf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -666,6 +666,8 @@ with pkgs;
   fetchFromRadicle = callPackage ../build-support/fetchradicle { };
   fetchRadiclePatch = callPackage ../build-support/fetchradiclepatch { };
 
+  fetchFromRNS = callPackage ../build-support/fetchrns { };
+
   fetchgx = callPackage ../build-support/fetchgx { };
 
   fetchItchIo = callPackage ../build-support/fetchitchio { };

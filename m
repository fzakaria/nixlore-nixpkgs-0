From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] heroic: add runtime dependencies and configuration options
Date: Sun, 08 Nov 2026 02:46:21 +0000
Message-ID: <584805.patch.43982266b4f5@nixpkgs.nixlore.dev>
In-Reply-To: <584805@nixpkgs.nixlore.dev>
References: <584805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805/commits/43982266b4f58c8fe9d392a73e142860b7c12d2c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add cabextract, curl, rsync, unzip and _7zz (exposed as 7z/7za/7zz,
  which heroic and winetricks look for) to the FHS env
- add commandLineArgs, extraProfile, extraPreBwrapCmds and extraBwrapArgs

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/he/heroic/package.nix | 40 ++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index d8034bceb24f..21f4952be9dc 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -1,25 +1,55 @@
 {
+  lib,
   steam,
   heroic-unwrapped,
+
+  # Extra flags passed to Heroic/Electron, e.g. "--enable-features=VaapiVideoDecoder"
+  commandLineArgs ? "",
   extraPkgs ? pkgs: [ ],
   extraLibraries ? pkgs: [ ],
   extraEnv ? { },
+  extraProfile ? "",
+  extraPreBwrapCmds ? "",
+  extraBwrapArgs ? [ ],
 }:
 
 steam.buildRuntimeEnv {
   pname = "heroic";
   inherit (heroic-unwrapped) version meta;
 
-  runScript = "heroic";
+  runScript = "heroic ${commandLineArgs}";
+
+  extraPkgs =
+    pkgs:
+    [
+      heroic-unwrapped
+      pkgs.cabextract
+      pkgs.curl
+      pkgs.rsync
+      pkgs.unzip
+      # winetricks and heroic look for `7z`
+      (pkgs.runCommand "7zz-compat" { } ''
+        mkdir -p $out/bin
+        ln -s ${lib.getExe pkgs._7zz} $out/bin/7z
+        ln -s ${lib.getExe pkgs._7zz} $out/bin/7za
+        ln -s ${lib.getExe pkgs._7zz} $out/bin/7zz
+      '')
+    ]
+    ++ extraPkgs pkgs;
+
+  inherit
+    extraLibraries
+    extraEnv
+    extraProfile
+    extraPreBwrapCmds
+    extraBwrapArgs
+    ;
 
-  extraPkgs = pkgs: [ heroic-unwrapped ] ++ extraPkgs pkgs;
-  inherit extraLibraries extraEnv;
+  privateTmp = false;
 
   extraInstallCommands = ''
     mkdir -p $out/share
     ln -s ${heroic-unwrapped}/share/applications $out/share
     ln -s ${heroic-unwrapped}/share/icons $out/share
   '';
-
-  privateTmp = false;
 }

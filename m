From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] minimal-bootstrap/writeTextFile: create builders ahead of time
Date: Sun, 26 Jul 2026 21:16:16 +0000
Message-ID: <546067.patch.e577fa2b35a8@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/e577fa2b35a8ac8cda5b862e9d75e0cbc1235de6
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/utils.nix         | 45 +++++++++++++------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
index e49e33abf00f..d2b28ab1b4af 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
@@ -60,6 +60,36 @@ rec {
   writeTextFile =
     let
       PATH = lib.makeBinPath [ mescc-tools-extra ];
+      builders = builtins.mapAttrs (_: builtins.toFile "write-text-file.kaem") {
+        emptyDestinationExecutable = ''
+          target=''${out}''${destination}
+          mkdir -p ''${out}''${destinationDir}
+          cp ''${textPath} ''${target}
+          chmod 555 ''${target}
+        '';
+        emptyDestinationNonExecutable = ''
+          target=''${out}''${destination}
+          mkdir -p ''${out}''${destinationDir}
+          cp ''${textPath} ''${target}
+        '';
+        nonEmptyDestinationExecutable = ''
+          target=''${out}''${destination}
+          cp ''${textPath} ''${target}
+          chmod 555 ''${target}
+        '';
+        nonEmptyDestinationNonExecutable = ''
+          target=''${out}''${destination}
+          cp ''${textPath} ''${target}
+        '';
+      };
+      getWriteTextFileBuilder =
+        destinationEmpty: executable:
+        if destinationEmpty then
+          if executable then builders.emptyDestinationExecutable else builders.emptyDestinationNonExecutable
+        else if executable then
+          builders.nonEmptyDestinationExecutable
+        else
+          builders.nonEmptyDestinationNonExecutable;
     in
     {
       name, # the name of the derivation
@@ -76,20 +106,7 @@ rec {
         "--verbose"
         "--strict"
         "--file"
-        (builtins.toFile "write-text-file.kaem" (
-          ''
-            target=''${out}''${destination}
-          ''
-          + lib.optionalString (destination == "") ''
-            mkdir -p ''${out}''${destinationDir}
-          ''
-          + ''
-            cp ''${textPath} ''${target}
-          ''
-          + lib.optionalString executable ''
-            chmod 555 ''${target}
-          ''
-        ))
+        (getWriteTextFileBuilder (destination == "") executable)
       ];
 
       inherit PATH;

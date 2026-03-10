From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isle-portable: use writeText instead of passAsFile
Date: Tue, 10 Mar 2026 10:53:38 +0000
Message-ID: <498506.patch.9b93def3cbd8@nixpkgs.nixlore.dev>
In-Reply-To: <498506@nixpkgs.nixlore.dev>
References: <498506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498506/commits/9b93def3cbd850ed60511fc6b879825e6a0046a3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isle-portable/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index 28b6638c7553..fc8ee37eb859 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -3,6 +3,7 @@
   callPackage,
   requireFile,
   runCommand,
+  writeText,
   makeBinaryWrapper,
   symlinkJoin,
   isle-portable-unwrapped ? callPackage ./unwrapped.nix { },
@@ -37,17 +38,7 @@ symlinkJoin (
     ) iniWithDisk;
 
     # Make a config ini file
-    iniFile =
-      runCommand "isle.ini"
-        {
-          passAsFile = [ "iniFile" ];
-
-          # Set the ISO path.
-          iniFile = lib.generators.toINI { } quotedIni;
-        }
-        ''
-          cp "$iniFilePath" "$out"
-        '';
+    iniFile = writeText "isle.ini" (lib.generators.toINI { } quotedIni);
   in
   {
     inherit (isle-portable-unwrapped) version;

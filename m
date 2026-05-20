From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pijuice: fix build
Date: Wed, 20 May 2026 21:13:37 +0000
Message-ID: <522386.patch.829ffa87cb1d@nixpkgs.nixlore.dev>
In-Reply-To: <522386@nixpkgs.nixlore.dev>
References: <522386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522386/commits/829ffa87cb1dd54fde148d52456e3cfcb588a634
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pijuice/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
index db6da3fbdaa2..e2c228224f9c 100644
--- a/pkgs/development/python-modules/pijuice/default.nix
+++ b/pkgs/development/python-modules/pijuice/default.nix
@@ -43,18 +43,14 @@ buildPythonPackage rec {
 
   # Remove the following files from the package:
   #
-  # pijuice_cli - A precompiled ELF binary that is a setuid wrapper for calling
-  #               pijuice_cli.py
-  #
-  # pijuiceboot - a precompiled ELF binary for flashing firmware. Not needed for
-  #               the python library.
+  # pijuiceboot{32,64} - precompiled ELF binaries for flashing firmware.
+  #                      Not needed for the python library.
   #
   # pijuice_sys.py - A program that acts as a system daemon for monitoring the
   #                  pijuice.
-  preFixup = ''
-    rm $out/bin/pijuice_cli
+  postFixup = ''
     rm $out/bin/pijuice_sys.py
-    rm $out/bin/pijuiceboot
+    rm $out/bin/pijuiceboot{32,64}
     mv $out/bin/pijuice_cli.py $out/bin/pijuice_cli
   '';
 

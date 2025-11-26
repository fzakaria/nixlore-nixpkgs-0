From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] {open-watcom-v2,open-watcom-bin}: Adjust looked-for strings in file output
Date: Wed, 26 Nov 2025 13:13:03 +0000
Message-ID: <465255.patch.bca8055d7ffb@nixpkgs.nixlore.dev>
In-Reply-To: <465255@nixpkgs.nixlore.dev>
References: <465255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465255/commits/bca8055d7ffb9f2b4d667743467ec2c8bdd9272c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe7ee795712792b48cbec9559a14f9e21137e4cf)
---
 pkgs/development/compilers/open-watcom/wrapper.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/open-watcom/wrapper.nix b/pkgs/development/compilers/open-watcom/wrapper.nix
index 54b06d7db4fb..f82502c306e6 100644
--- a/pkgs/development/compilers/open-watcom/wrapper.nix
+++ b/pkgs/development/compilers/open-watcom/wrapper.nix
@@ -151,15 +151,15 @@ let
 
                   echo "Test file format"
                   file ./linux
-                  file ./linux | grep "32-bit" | grep -q "Linux"
+                  file ./linux | grep "ELF 32-bit" | grep -q "Linux"
                   file ./nt.exe
-                  file ./nt.exe | grep "PE32" | grep -q "Windows"
+                  file ./nt.exe | grep "PE32 executable" | grep -q "Windows"
                   file ./dos4g.exe
-                  file ./dos4g.exe | grep "MS-DOS" | grep -q "executable, LE"
+                  file ./dos4g.exe | grep "MS-DOS executable" | grep -q "LE executable"
                   file ./windows.exe
-                  file ./windows.exe | grep "MS-DOS" | grep -q "Windows 3.00"
+                  file ./windows.exe | grep "MS-DOS executable" | grep -q "NE for MS Windows 3."
                   file ./dos.exe
-                  file ./dos.exe | grep "MS-DOS" | grep -v "LE" | grep -qv "Windows 3."
+                  file ./dos.exe | grep "MS-DOS executable" | grep -q "MZ for MS-DOS"
                   touch $out
                 '';
           };

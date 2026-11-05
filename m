From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.systemtap: enable strictDeps, structuredAttrs
Date: Thu, 05 Nov 2026 10:23:50 +0000
Message-ID: <583556.patch.1d51f2c3118c@nixpkgs.nixlore.dev>
In-Reply-To: <583556@nixpkgs.nixlore.dev>
References: <583556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583556/commits/1d51f2c3118cb37554aebfb328503155ca6c6b16
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/profiling/systemtap/default.nix     | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
index b768c92da1f8..96c5f151f799 100644
--- a/pkgs/development/tools/profiling/systemtap/default.nix
+++ b/pkgs/development/tools/profiling/systemtap/default.nix
@@ -15,12 +15,18 @@ let
   inherit (kernel) stdenv;
 
   ## symlink farm for --sysroot flag
-  sysroot = runCommand "systemtap-sysroot-${kernel.version}" { } ''
-    mkdir -p $out/boot $out/usr/lib/debug
-    ln -s ${kernel.dev}/vmlinux ${kernel.dev}/lib $out
-    ln -s ${kernel.dev}/vmlinux $out/usr/lib/debug
-    ln -s ${kernel}/System.map $out/boot/System.map-${kernel.version}
-  '';
+  sysroot =
+    runCommand "systemtap-sysroot-${kernel.version}"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir -p $out/boot $out/usr/lib/debug
+        ln -s ${kernel.dev}/vmlinux ${kernel.dev}/lib $out
+        ln -s ${kernel.dev}/vmlinux $out/usr/lib/debug
+        ln -s ${kernel}/System.map $out/boot/System.map-${kernel.version}
+      '';
 
   pypkgs = with python3.pkgs; makePythonPath [ pyparsing ];
 
@@ -29,6 +35,8 @@ runCommand "systemtap-${systemtap-unwrapped.version}"
   {
     stapBuild = systemtap-unwrapped;
     nativeBuildInputs = [ makeWrapper ];
+    strictDeps = true;
+    __structuredAttrs = true;
     passthru.tests = { inherit (nixosTests.systemtap) linux_default linux_latest; };
     inherit (systemtap-unwrapped) meta version pname;
   }

From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dart: stop pinning python 3.12
Date: Fri, 21 Aug 2026 15:37:24 +0000
Message-ID: <555106.patch.64a6fcd119ce@nixpkgs.nixlore.dev>
In-Reply-To: <555106@nixpkgs.nixlore.dev>
References: <555106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555106/commits/64a6fcd119cee046981414fdd5ff25a7a2928a26
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/source/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 78fc2821b901..2345180b7590 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -15,7 +15,7 @@
   nix-update,
   pax-utils,
   pkg-config,
-  python312,
+  python3,
   ripgrep,
   stdenv,
   writableTmpDirAsHomeHook,
@@ -43,7 +43,7 @@ let
 
   buildArchInfo = getArchInfo stdenv.buildPlatform;
 
-  python3 = python312.withPackages (
+  pythonEnv = python3.withPackages (
     ps: with ps; [
       httplib2
       six
@@ -90,7 +90,7 @@ let
         target_cpu = ['x64', 'arm64', 'riscv64']
         target_cpu_only = True
       ''} .gclient
-      export PATH=${python3}/bin:$PATH:${tools.depot_tools}
+      export PATH=${pythonEnv}/bin:$PATH:${tools.depot_tools}
       python3 ${tools.depot_tools}/gclient.py sync --no-history --nohooks --noprehooks
       find sdk -name ".versions" -type d -exec rm -rf {} +
       rm --recursive --force sdk/buildtools/sysroot
@@ -126,7 +126,7 @@ dart-bin.overrideAttrs (oldAttrs: {
   nativeBuildInputs = [
     gitMinimal
     gitSetupHook
-    python312
+    python3
     ripgrep
     pkg-config
   ];

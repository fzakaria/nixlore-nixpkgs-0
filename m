From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rr: fix check dependencies and add some context on doCheck=false
Date: Wed, 21 Oct 2026 22:23:35 +0000
Message-ID: <577068.patch.e4d7ad5d56a7@nixpkgs.nixlore.dev>
In-Reply-To: <577068@nixpkgs.nixlore.dev>
References: <577068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577068/commits/e4d7ad5d56a7b0e17a404aa65f9580f0e5b51f0f
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/rr/default.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/rr/default.nix b/pkgs/development/tools/analysis/rr/default.nix
index 10b80baad9e5..e4d1a232bd49 100644
--- a/pkgs/development/tools/analysis/rr/default.nix
+++ b/pkgs/development/tools/analysis/rr/default.nix
@@ -6,8 +6,11 @@
   bash,
   capnproto,
   cmake,
+  coreutils,
   gdb,
+  jq,
   libpfm,
+  lldb,
   makeWrapper,
   nix-update-script,
   pkg-config,
@@ -33,6 +36,8 @@ stdenv'.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/Command.cc --replace '_BSD_SOURCE' '_DEFAULT_SOURCE'
+    substituteInPlace src/test/{checksum_sanity,mremap_after_coalesce,signal_frame}.c \
+      --replace-fail '"/bin/ls"' '"${lib.getExe' coreutils "ls"}"'
     patchShebangs src
   '';
 
@@ -55,7 +60,7 @@ stdenv'.mkDerivation (finalAttrs: {
     cmake
     makeWrapper
     pkg-config
-    python3.pythonOnBuildForHost
+    (python3.pythonOnBuildForHost.withPackages (ps: [ ps.pexpect ]))
     which
   ];
 
@@ -70,6 +75,13 @@ stdenv'.mkDerivation (finalAttrs: {
     zstd
   ];
 
+  nativeCheckInputs = [
+    gdb
+    jq
+    lldb
+    procps
+  ];
+
   cmakeFlags = [
     (lib.cmakeBool "disable32bit" (!stdenv.hostPlatform.isx86_64))
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
@@ -80,7 +92,9 @@ stdenv'.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "fortify" ];
 
-  # FIXME
+  # FIXME: checks were disabled with rr-5.7.0 (2023-10) and are not expected to
+  # pass since they require hardware support on some machines. The update to
+  # rr-5.10.0 (2026-10) fixed test deps: 60/3316 tests fail on a Zen 4 machine.
   doCheck = false;
 
   preCheck = "export HOME=$TMPDIR";

From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openshell: fix checkPhase in the build sandbox
Date: Fri, 02 Oct 2026 07:43:18 +0000
Message-ID: <569334.patch.bf3b061f9aec@nixpkgs.nixlore.dev>
In-Reply-To: <569334@nixpkgs.nixlore.dev>
References: <569334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569334/commits/bf3b061f9aec08e6ffdeb95b63161f1c19336b00
X-GitHub-Login: glmlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.1.x tests run `ssh -G`, write under $HOME, and exec fixture
scripts that call /bin/sleep and /bin/dd.
---
 pkgs/by-name/op/openshell/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index af1fe579f78f..2bb498d02cc3 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -4,8 +4,11 @@
   fetchFromGitHub,
   rustPlatform,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   cacert,
+  coreutils,
   gitMinimal,
+  openssh,
   pkg-config,
   z3,
 }:
@@ -33,6 +36,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [
     cacert
     gitMinimal
+    openssh
+    writableTmpDirAsHomeHook
   ];
 
   postPatch = ''
@@ -42,6 +47,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # only build openshell-cli crate
     substituteInPlace Cargo.toml \
       --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli"]'
+    # test fixtures exec tools at FHS paths absent from the build sandbox
+    substituteInPlace crates/openshell-core/src/e2fsprogs.rs \
+      --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}' \
+      --replace-fail '/bin/dd' '${lib.getExe' coreutils "dd"}'
   '';
 
   env = {

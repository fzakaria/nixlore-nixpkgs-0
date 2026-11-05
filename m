From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tetragon: versionCheckHook
Date: Thu, 05 Nov 2026 04:54:20 +0000
Message-ID: <583466.patch.769e9353d589@nixpkgs.nixlore.dev>
In-Reply-To: <583466@nixpkgs.nixlore.dev>
References: <583466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583466/commits/769e9353d5899c2e8f4ca857c1a83d341802d716
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetragon/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
index d311f3c2f282..d263e6d490fc 100644
--- a/pkgs/by-name/te/tetragon/package.nix
+++ b/pkgs/by-name/te/tetragon/package.nix
@@ -11,6 +11,7 @@
   gitMinimal,
   installShellFiles,
   nix-update-script,
+  versionCheckHook,
 }:
 let
   go = go_1_27;
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env = {
+    VERSION = finalAttrs.version;
     LOCAL_CLANG = 1;
     LOCAL_CLANG_FORMAT = 1;
     NIX_CFLAGS_COMPILE = "-fno-stack-protector -Qunused-arguments -Wno-default-const-init-var-unsafe";
@@ -92,6 +94,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
+  versionCheckProgram = "${placeholder "out"}/bin/tetra";
+  versionCheckProgramArg = "version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Real-time, eBPF-based Security Observability and Runtime Enforcement tool";
     homepage = "https://github.com/cilium/tetragon";

From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/82] swiftPackages.sourcekit-lsp: add version check to make sure it runs
Date: Wed, 14 Oct 2026 12:58:09 +0000
Message-ID: <574002.patch.e11af47a1ab5@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/e11af47a1ab57946c9409f7888da666503b54e0b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/so/sourcekit-lsp/package.nix  | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
index 002f231f1707..1818323108c0 100644
--- a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
+++ b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
@@ -20,6 +20,7 @@
   swift-tools-protocols,
   swift-tools-support-core,
   swiftpm,
+  versionCheckHook,
   swift_release,
   swift_sources,
 }:
@@ -131,6 +132,13 @@ stdenv.mkDerivation (finalAttrs: {
       done
     '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "--help";
+  preVersionCheck = "version='OVERVIEW: Language Server Protocol implementation'";
+
+  doInstallCheck = true;
+
   __structuredAttrs = true;
 
   meta = {

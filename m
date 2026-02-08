From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcc.libbpf-tools: init at 0.35.0
Date: Sun, 08 Feb 2026 06:33:50 +0000
Message-ID: <488227.patch.2ea8a877a915@nixpkgs.nixlore.dev>
In-Reply-To: <488227@nixpkgs.nixlore.dev>
References: <488227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488227/commits/2ea8a877a915bdcb2954a094953e7a03889747ce
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcc/package.nix | 51 +++++++++++++++++++++++++++++----
 1 file changed, 45 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
index ccc87a826181..f5a6c0f3975e 100644
--- a/pkgs/by-name/bc/bcc/package.nix
+++ b/pkgs/by-name/bc/bcc/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   audit,
   bash,
   bison,
@@ -19,20 +20,54 @@
   readline,
   replaceVars,
   zip,
+  linuxHeaders,
+  openssl,
+  libbfd,
+  libcap,
 }:
 
-python3Packages.buildPythonApplication rec {
-  pname = "bcc";
+let
   version = "0.35.0";
-  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "iovisor";
     repo = "bcc";
     tag = "v${version}";
-    hash = "sha256-eP/VEq7cPALi2oDKAZFQGQ3NExdmcBKyi6ddRZiYmbI=";
+    fetchSubmodules = true;
+    hash = "sha256-JafewZ7EEzIQlMWFmHxPfaBd7VJ0HF0gvz/akbxDCCI=";
   };
 
+  libbpf-tools = stdenv.mkDerivation (finalAttrs: {
+    pname = "libbpf-tools";
+    inherit version src;
+
+    sourceRoot = "${finalAttrs.src.name}/libbpf-tools";
+
+    nativeBuildInputs = [
+      llvmPackages.llvm
+    ];
+
+    buildInputs = [
+      llvmPackages.libclang
+      elfutils
+      openssl
+      linuxHeaders
+      libbfd
+      libcap
+    ];
+
+    preBuild = ''
+      makeFlagsArray+=(prefix=''${out} BPFCFLAGS="-I${linuxHeaders}/include -g -O2 -Wall -Werror=undef")
+    '';
+  });
+in
+python3Packages.buildPythonApplication rec {
+  pname = "bcc";
+  inherit version;
+  pyproject = false;
+
+  inherit src;
+
   patches = [
     # This is needed until we fix
     # https://github.com/NixOS/nixpkgs/issues/40427
@@ -126,8 +161,12 @@ python3Packages.buildPythonApplication rec {
     "man"
   ];
 
-  passthru.tests = {
-    bpf = nixosTests.bpf;
+  passthru = {
+    tests = {
+      bpf = nixosTests.bpf;
+    };
+
+    libbpf-tools = libbpf-tools;
   };
 
   meta = {

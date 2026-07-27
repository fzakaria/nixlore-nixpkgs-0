From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libcap_ng: support building python bindings
Date: Mon, 27 Jul 2026 12:22:04 +0000
Message-ID: <546283.patch.a7bd1086d028@nixpkgs.nixlore.dev>
In-Reply-To: <546283@nixpkgs.nixlore.dev>
References: <546283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546283/commits/a7bd1086d028c0523e9eddb22c26331538162fc8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap_ng/package.nix | 28 ++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index fd7a59d34cd5..17dd86606054 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -7,6 +7,9 @@
   swig,
   testers,
   nix-update-script,
+  linuxHeaders,
+  python3Packages,
+  withPython ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,6 +38,17 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
     swig
+  ]
+  ++ lib.optionals withPython [
+    python3Packages.python # m4
+  ];
+
+  buildInputs = lib.optionals withPython [
+    python3Packages.python
+  ];
+
+  nativeCheckInputs = lib.optionals withPython [
+    python3Packages.pythonImportsCheckHook
   ];
 
   outputs = [
@@ -44,7 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--without-python"
+    (lib.withFeature withPython "python")
+    "--with-capability_header='${linuxHeaders}/include/linux/capability.h'" # required to link bindings
   ];
 
   passthru = {
@@ -58,7 +73,18 @@ stdenv.mkDerivation (finalAttrs: {
   # see https://github.com/stevegrubb/libcap-ng?tab=readme-ov-file#note-to-distributions
   doCheck = true;
 
+  pythonImportsCheck = [
+    "capng"
+  ];
+
+  preCheck = ''
+    patchShebangs bindings/test bindings/python3/test
+  '';
+
   meta = {
+    broken =
+      # m4 python include script fails if cpu bit depth is different across build/host architectures
+      withPython && (stdenv.hostPlatform.parsed.cpu.bits != stdenv.buildPlatform.parsed.cpu.bits);
     changelog = "https://people.redhat.com/sgrubb/libcap-ng/ChangeLog";
     description = "Library for working with POSIX capabilities";
     homepage = "https://people.redhat.com/sgrubb/libcap-ng/";

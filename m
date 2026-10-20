From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grpcio: link vendored roots.pem to cacert
Date: Tue, 20 Oct 2026 19:19:48 +0000
Message-ID: <576514.patch.57a4f0f3cab7@nixpkgs.nixlore.dev>
In-Reply-To: <576514@nixpkgs.nixlore.dev>
References: <576514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576514/commits/57a4f0f3cab7cab751a2523210bdc58872e5022d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grpcio sets a roots override callback. The callback returns the
vendored grpc/_cython/_credentials/roots.pem. gRPC core calls it before
it tries the system trust store, so grpcio always uses the vendored
copy. That copy does not get cacert updates. It still contains
emSign ECC Root CA - G3, for example.

Replace the vendored file with a link to the cacert bundle, so that
a cacert update also updates the grpcio trust store.
GRPC_DEFAULT_SSL_ROOTS_FILE_PATH still overrides it.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/development/python-modules/grpcio/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 6e85ffd1f59f..19902fc2e4f8 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -2,12 +2,14 @@
   lib,
   stdenv,
   buildPythonPackage,
+  cacert,
   c-ares,
   cython,
   fetchPypi,
   openssl,
   pkg-config,
   protobuf,
+  python,
   typing-extensions,
   setuptools,
   zlib,
@@ -76,6 +78,11 @@ buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt \
+      $out/${python.sitePackages}/grpc/_cython/_credentials/roots.pem
+  '';
+
   pythonImportsCheck = [ "grpc" ];
 
   meta = {

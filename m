From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awscrt: link system aws libraries
Date: Wed, 02 Dec 2026 20:04:08 +0000
Message-ID: <596784.patch.37793c792dfd@nixpkgs.nixlore.dev>
In-Reply-To: <596784@nixpkgs.nixlore.dev>
References: <596784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596784/commits/37793c792dfd78f6e000d5ab1979232c54d2f23c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as is preferred in nixpkgs, we should link against the system versions
of these libraries instead of the versions that are vendored in the
python library. this lets us take quick advantage of security updates
(especially important for security-critical libraries like s2n-tls) and
reduces build times. this also happens to fix the build under clang 23,
as one of the vendored libraries broke there but the nixpkgs versions do
not.
---
 .../python-modules/awscrt/default.nix         | 34 ++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
index d23d73a510f9..0b8600cab436 100644
--- a/pkgs/development/python-modules/awscrt/default.nix
+++ b/pkgs/development/python-modules/awscrt/default.nix
@@ -3,9 +3,17 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  cmake,
-  perl,
-  stdenv,
+  aws-c-auth,
+  aws-c-cal,
+  aws-c-common,
+  aws-c-compression,
+  aws-c-event-stream,
+  aws-c-http,
+  aws-c-io,
+  aws-c-mqtt,
+  aws-c-s3,
+  aws-checksums,
+  s2n-tls,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -20,11 +28,19 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [ cmake ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ perl ];
-
-  hardeningDisable = [ "fortify" ]; # needed for jitterentropy
-
-  dontUseCmakeConfigure = true;
+  buildInputs = [
+    aws-c-auth
+    aws-c-cal
+    aws-c-common
+    aws-c-compression
+    aws-c-event-stream
+    aws-c-http
+    aws-c-io
+    aws-c-mqtt
+    aws-c-s3
+    aws-checksums
+    s2n-tls
+  ];
 
   pythonImportsCheck = [ "awscrt" ];
 
@@ -32,6 +48,8 @@ buildPythonPackage (finalAttrs: {
   # https://github.com/awslabs/aws-crt-python/issues/281
   doCheck = false;
 
+  env.AWS_CRT_BUILD_USE_SYSTEM_LIBS = 1;
+
   meta = {
     homepage = "https://github.com/awslabs/aws-crt-python";
     changelog = "https://github.com/awslabs/aws-crt-python/releases/tag/v${finalAttrs.version}";

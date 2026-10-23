From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aliyun-python-sdk-core: use cacert bundle instead of vendored CA file
Date: Fri, 23 Oct 2026 00:27:45 +0000
Message-ID: <577578.patch.386c6797ed98@nixpkgs.nixlore.dev>
In-Reply-To: <577578@nixpkgs.nixlore.dev>
References: <577578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577578/commits/386c6797ed98852ce23cb45252a274135cbe87c1
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/aliyun-python-sdk-core/default.nix      | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/aliyun-python-sdk-core/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-core/default.nix
index ad296b3084f9..72c7afe27a72 100644
--- a/pkgs/development/python-modules/aliyun-python-sdk-core/default.nix
+++ b/pkgs/development/python-modules/aliyun-python-sdk-core/default.nix
@@ -1,9 +1,11 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   cryptography,
   fetchPypi,
   jmespath,
+  python,
   setuptools,
 }:
 
@@ -29,6 +31,11 @@ buildPythonPackage (finalAttrs: {
   # All components are stored in a mono repo
   doCheck = false;
 
+  postFixup = ''
+    rm $out/${python.sitePackages}/aliyunsdkcore/vendored/requests/packages/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/${python.sitePackages}/aliyunsdkcore/vendored/requests/packages/certifi/cacert.pem
+  '';
+
   pythonImportsCheck = [ "aliyunsdkcore" ];
 
   meta = {

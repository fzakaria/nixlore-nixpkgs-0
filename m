From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stripe: use cacert bundle instead of vendored CA file
Date: Fri, 23 Oct 2026 00:29:08 +0000
Message-ID: <577579.patch.d5057d1c98ce@nixpkgs.nixlore.dev>
In-Reply-To: <577579@nixpkgs.nixlore.dev>
References: <577579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577579/commits/d5057d1c98cec94c78f568f628238af4d6630108
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/stripe/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/stripe/default.nix b/pkgs/development/python-modules/stripe/default.nix
index a3724f51fbf9..4a9323d4b474 100644
--- a/pkgs/development/python-modules/stripe/default.nix
+++ b/pkgs/development/python-modules/stripe/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchPypi,
+  python,
   requests,
   flit-core,
   typing-extensions,
@@ -27,6 +29,11 @@ buildPythonPackage rec {
   # Tests require network connectivity and there's no easy way to disable them
   doCheck = false;
 
+  postFixup = ''
+    rm $out/${python.sitePackages}/stripe/data/ca-certificates.crt
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/${python.sitePackages}/stripe/data/ca-certificates.crt
+  '';
+
   pythonImportsCheck = [ "stripe" ];
 
   meta = {

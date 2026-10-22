From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.raven: use cacert bundle instead of vendored CA file
Date: Thu, 22 Oct 2026 00:25:01 +0000
Message-ID: <577134.patch.d1ba4d092b35@nixpkgs.nixlore.dev>
In-Reply-To: <577134@nixpkgs.nixlore.dev>
References: <577134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577134/commits/d1ba4d092b353ee8717262e3f23ccbc8e917c765
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/raven/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/raven/default.nix b/pkgs/development/python-modules/raven/default.nix
index 85d83139dd7e..56e15c8b949b 100644
--- a/pkgs/development/python-modules/raven/default.nix
+++ b/pkgs/development/python-modules/raven/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
+  python,
   blinker,
   flask,
 }:
@@ -21,6 +23,11 @@ buildPythonPackage rec {
   # requires outdated dependencies which have no official support for python 3.4
   doCheck = false;
 
+  postFixup = ''
+    rm $out/${python.sitePackages}/raven/data/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/${python.sitePackages}/raven/data/cacert.pem
+  '';
+
   pythonImportsCheck = [ "raven" ];
 
   optional-dependencies = {

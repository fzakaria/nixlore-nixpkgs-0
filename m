From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pex: use cacert bundle instead of vendored CA bundle
Date: Sun, 25 Oct 2026 00:47:07 +0000
Message-ID: <578576.patch.666f3eff3e3b@nixpkgs.nixlore.dev>
In-Reply-To: <578576@nixpkgs.nixlore.dev>
References: <578576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578576/commits/666f3eff3e3b466339f9a1c7c905049965346620
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/development/python-modules/pex/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index 9ea3f75960c8..274e213d8ed8 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   fetchPypi,
   fetchurl,
+  python,
   setuptools,
 }:
 let
@@ -54,6 +56,12 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  postInstall = ''
+    rm $out/${python.sitePackages}/pex/vendor/_vendored/pip/pip/_vendor/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt \
+      $out/${python.sitePackages}/pex/vendor/_vendored/pip/pip/_vendor/certifi/cacert.pem
+  '';
+
   # A few more dependencies I don't want to handle right now...
   doCheck = false;
 

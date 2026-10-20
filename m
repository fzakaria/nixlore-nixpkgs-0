From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.botocore: use certifi for the CA bundle
Date: Tue, 20 Oct 2026 22:36:11 +0000
Message-ID: <576583.patch.b17bf958b309@nixpkgs.nixlore.dev>
In-Reply-To: <576583@nixpkgs.nixlore.dev>
References: <576583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576583/commits/b17bf958b3099da0b5b803f116d1dace8c421b10
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

botocore takes its CA bundle from certifi.where() when it can import
certifi, and falls back to its own cacert.pem otherwise. certifi was not
a dependency, so the fallback was always used. The nixpkgs certifi reads
NIX_SSL_CERT_FILE, and otherwise uses the cacert bundle.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/development/python-modules/botocore/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 0984c82d0047..3465c3ebb591 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -9,6 +9,7 @@
   setuptools,
 
   # dependencies
+  certifi,
   jmespath,
   python-dateutil,
   urllib3,
@@ -39,6 +40,8 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    # not required upstream, but without it botocore uses the cacert.pem above and ignores NIX_SSL_CERT_FILE
+    certifi
     jmespath
     python-dateutil
     urllib3

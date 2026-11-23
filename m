From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.botocore: use certifi for the CA bundle
Date: Mon, 23 Nov 2026 19:03:11 +0000
Message-ID: <592220.patch.1503eb427ef5@nixpkgs.nixlore.dev>
In-Reply-To: <592220@nixpkgs.nixlore.dev>
References: <592220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592220/commits/1503eb427ef59f9bfb864db7b4149d97f8f36cb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

botocore takes its CA bundle from certifi.where() when it can import
certifi, and falls back to its own cacert.pem otherwise. certifi was not
a dependency, so the fallback was always used. The nixpkgs certifi reads
NIX_SSL_CERT_FILE, and otherwise uses the cacert bundle.

Assisted-by: Claude Code (claude-opus-5)
(cherry picked from commit b17bf958b3099da0b5b803f116d1dace8c421b10)
---
 pkgs/development/python-modules/botocore/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 9164bcd76bb9..e15b717020d0 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -8,6 +8,7 @@
   setuptools,
 
   # dependencies
+  certifi,
   jmespath,
   python-dateutil,
   urllib3,
@@ -34,6 +35,8 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    # not required upstream, but without it botocore uses the cacert.pem above and ignores NIX_SSL_CERT_FILE
+    certifi
     jmespath
     python-dateutil
     urllib3

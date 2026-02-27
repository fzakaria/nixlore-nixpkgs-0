From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pproxy: 2.7.9 -> 2.7.0
Date: Fri, 27 Feb 2026 00:57:48 +0000
Message-ID: <494536.patch.47249e0f1461@nixpkgs.nixlore.dev>
In-Reply-To: <494536@nixpkgs.nixlore.dev>
References: <494536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494536/commits/47249e0f146131ee6baf498ae08cc59cce9b5d6c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgraded to unbreak psycopg tests.
---
 pkgs/development/python-modules/pproxy/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
index 39b9f9f582ea..bf2f4caec394 100644
--- a/pkgs/development/python-modules/pproxy/default.nix
+++ b/pkgs/development/python-modules/pproxy/default.nix
@@ -8,18 +8,19 @@
   aioquic,
   python-daemon,
   setuptools,
+  psycopg,
 }:
 
 buildPythonPackage rec {
   pname = "pproxy";
-  version = "2.7.9";
+  version = "2.7.0"; # Test psycopg on upgrade!
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qwj";
     repo = "python-proxy";
     tag = version;
-    hash = "sha256-DWxbU2LtXzec1T175cMVJuWuhnxWYhe0FH67stMyOTM=";
+    hash = "sha256-2laRO7G85VIpRI5D7J5Z7PhTvmOXhUgWVx3G/Wtpc4I=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -53,6 +54,10 @@ buildPythonPackage rec {
     done
   '';
 
+  passthru.tests = {
+    inherit psycopg;
+  };
+
   meta = {
     description = "Proxy server that can tunnel among remote servers by regex rules";
     mainProgram = "pproxy";

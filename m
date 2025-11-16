From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mitmproxy: add NixOS test to passthru.tests
Date: Sun, 16 Nov 2025 15:15:39 +0000
Message-ID: <462265.patch.e467c7d5b999@nixpkgs.nixlore.dev>
In-Reply-To: <462265@nixpkgs.nixlore.dev>
References: <462265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462265/commits/e467c7d5b9990fe62ae4d014b8ed599b63728942
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index eacee3afb4b6..78cc884abc32 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -18,6 +18,7 @@
   ldap3,
   mitmproxy-rs,
   msgpack,
+  nixosTests,
   publicsuffix2,
   pyopenssl,
   pyparsing,
@@ -147,6 +148,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mitmproxy" ];
 
+  passthru.tests = {
+    inherit (nixosTests) mitmproxy;
+  };
+
   meta = with lib; {
     description = "Man-in-the-middle proxy";
     homepage = "https://mitmproxy.org/";

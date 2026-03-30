From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.discid: run tests
Date: Mon, 30 Mar 2026 23:10:22 +0000
Message-ID: <505135.patch.3eea9d81421b@nixpkgs.nixlore.dev>
In-Reply-To: <505135@nixpkgs.nixlore.dev>
References: <505135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505135/commits/3eea9d81421b3874415682cb5f9b93655ad7af8c
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discid/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
index 23f002b900ef..622d45e84f73 100644
--- a/pkgs/development/python-modules/discid/default.nix
+++ b/pkgs/development/python-modules/discid/default.nix
@@ -8,6 +8,7 @@
   sphinxHook,
   sphinx-autodoc-typehints,
   sphinx-rtd-theme,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -45,6 +46,10 @@ buildPythonPackage rec {
     sphinx-rtd-theme
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   meta = {
     description = "Python binding of libdiscid";
     homepage = "https://python-discid.readthedocs.org/";

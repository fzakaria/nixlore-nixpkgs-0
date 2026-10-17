From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.urllib3-future: skip tests that are incompatible with python-socks v3
Date: Sat, 17 Oct 2026 20:38:31 +0000
Message-ID: <575392.patch.a5f77575944c@nixpkgs.nixlore.dev>
In-Reply-To: <575392@nixpkgs.nixlore.dev>
References: <575392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575392/commits/a5f77575944c57d0ebe5bce3a542ee00393d1fe4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urllib3-future/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 186232836732..87d98db2e77f 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -84,6 +84,9 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # test connects to the internet
     "test/contrib/test_resolver.py::test_url_resolver"
+    # https://github.com/jawah/urllib3.future/issues/437
+    "test/contrib/asynchronous/test_socks.py"
+    "test/contrib/test_socks.py"
   ];
 
   meta = {

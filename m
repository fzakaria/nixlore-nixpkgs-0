From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.niquests: skip tests that are incompatible with python-socks v3
Date: Sat, 17 Oct 2026 20:38:32 +0000
Message-ID: <575392.patch.c26b61ef7a2c@nixpkgs.nixlore.dev>
In-Reply-To: <575392@nixpkgs.nixlore.dev>
References: <575392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575392/commits/c26b61ef7a2c701817de1e3d902f86b407f60047
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niquests/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/niquests/default.nix b/pkgs/development/python-modules/niquests/default.nix
index c0da7f71d246..4fde1aa3d909 100644
--- a/pkgs/development/python-modules/niquests/default.nix
+++ b/pkgs/development/python-modules/niquests/default.nix
@@ -73,6 +73,8 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.socks;
 
   disabledTestPaths = [
+    # broken by python-socks v3
+    "tests/test_lowlevel.py::test_use_proxy_from_environment"
     # tests connect to the internet
     "tests/test_requests.py"
     # we don't care about coverage

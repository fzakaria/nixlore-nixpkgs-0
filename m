From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.caldav: fix tests on Darwin
Date: Fri, 27 Mar 2026 18:51:03 +0000
Message-ID: <504199.patch.300da03a9d0b@nixpkgs.nixlore.dev>
In-Reply-To: <504199@nixpkgs.nixlore.dev>
References: <504199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504199/commits/300da03a9d0b90000d70a1717e3862d15d08f26a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caldav/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 4403aff4125f..2ad6b596042d 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -70,6 +70,8 @@ buildPythonPackage rec {
     "test_rfc8764_test_conf"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "caldav" ];
 
   meta = {

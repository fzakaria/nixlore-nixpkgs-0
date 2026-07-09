From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.vdirsyncer: add NixOS test to passthru.tests
Date: Thu, 09 Jul 2026 02:47:02 +0000
Message-ID: <539799.patch.6e3ffc411982@nixpkgs.nixlore.dev>
In-Reply-To: <539799@nixpkgs.nixlore.dev>
References: <539799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539799/commits/6e3ffc411982b934ca10a637f7682d9d570db1ec
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vdirsyncer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index c7aeb7d4f1ef..39fc9d66bb54 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -17,6 +17,7 @@
   pytest-asyncio,
   trustme,
   aioresponses,
+  nixosTests,
   versionCheckHook,
 }:
 
@@ -70,6 +71,10 @@ buildPythonPackage rec {
     versionCheckHook
   ];
 
+  passthru.tests = {
+    inherit (nixosTests) vdirsyncer;
+  };
+
   meta = {
     description = "Synchronize calendars and contacts";
     homepage = "https://github.com/pimutils/vdirsyncer";

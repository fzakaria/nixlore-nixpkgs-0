From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aiosmtplib: cleanup
Date: Wed, 16 Sep 2026 14:04:24 +0000
Message-ID: <563909.patch.fdffa9859a12@nixpkgs.nixlore.dev>
In-Reply-To: <563909@nixpkgs.nixlore.dev>
References: <563909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563909/commits/fdffa9859a12a1ebd6eb02c78f1917b2018fe18b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosmtplib/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiosmtplib/default.nix b/pkgs/development/python-modules/aiosmtplib/default.nix
index ee00d3d53dad..774f8f588672 100644
--- a/pkgs/development/python-modules/aiosmtplib/default.nix
+++ b/pkgs/development/python-modules/aiosmtplib/default.nix
@@ -1,10 +1,14 @@
 {
   lib,
-  aiosmtpd,
   buildPythonPackage,
   fetchFromGitHub,
-  hypothesis,
+
+  # build-system
   hatchling,
+
+  # tests
+  aiosmtpd,
+  hypothesis,
   pytest-asyncio,
   pytestCheckHook,
   trustme,
@@ -37,7 +41,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Module which provides a SMTP client";
     homepage = "https://github.com/cole/aiosmtplib";
-    changelog = "https://github.com/cole/aiosmtplib/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/cole/aiosmtplib/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };

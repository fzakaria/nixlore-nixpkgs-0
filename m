From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.aiogram: fix build failure
Date: Fri, 02 Jan 2026 22:27:37 +0000
Message-ID: <476393.patch.b87e7a33aa9b@nixpkgs.nixlore.dev>
In-Reply-To: <476393@nixpkgs.nixlore.dev>
References: <476393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476393/commits/b87e7a33aa9be0bc31b6e44a8bcda39b6e36b146
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the tests were failing with the following:
> DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated and slate...
---
 pkgs/development/python-modules/aiogram/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
index 09db1d9520aa..df75ddcf2b0b 100644
--- a/pkgs/development/python-modules/aiogram/default.nix
+++ b/pkgs/development/python-modules/aiogram/default.nix
@@ -76,6 +76,11 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  pytestFlags = [
+    # DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated and slate...
+    "-Wignore::DeprecationWarning"
+  ];
+
   pythonImportsCheck = [ "aiogram" ];
 
   passthru.updateScript = gitUpdater {

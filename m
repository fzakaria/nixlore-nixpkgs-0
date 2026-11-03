From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autosuspend: add missing test dependencies
Date: Tue, 03 Nov 2026 01:04:49 +0000
Message-ID: <582499.patch.daf58195ed08@nixpkgs.nixlore.dev>
In-Reply-To: <582499@nixpkgs.nixlore.dev>
References: <582499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582499/commits/daf58195ed08df6493e26f0e80aa0613597cf28b
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests import doc/ext_autosuspend.py, which needs sphinx and docutils.

Assisted-by: DeepSeek Harness (deepseek-flash)
Assisted-by: Claude Agent SDK (claude-opus-5-5)
---
 pkgs/by-name/au/autosuspend/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
index 12f264b4f860..1346a62a025d 100644
--- a/pkgs/by-name/au/autosuspend/package.nix
+++ b/pkgs/by-name/au/autosuspend/package.nix
@@ -73,6 +73,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3.pkgs; [
     dbus
+    docutils
     freezegun
     pytest-cov-stub
     pytest-datadir
@@ -80,6 +81,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pytest-mock
     pytestCheckHook
     python-dbusmock
+    sphinx
   ];
 
   # Disable tests that need root

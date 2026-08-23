From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.uv-dynamic-versioning: add gitMinimal to nativeCheckInputs
Date: Sun, 23 Aug 2026 23:51:20 +0000
Message-ID: <555900.patch.1c04b95b22d1@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/1c04b95b22d1c920d96b34d53d5bfd4126b37a70
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wasn't needed before because gitpython previously propagated it.
---
 .../python-modules/uv-dynamic-versioning/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
index 178ab5803106..1757e399c7cc 100644
--- a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
@@ -12,6 +12,7 @@
   tomlkit,
 
   # tests
+  gitMinimal,
   gitpython,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
@@ -52,6 +53,7 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
+    gitMinimal
     gitpython
     pytestCheckHook
     writableTmpDirAsHomeHook

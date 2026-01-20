From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.asyncstdlib: disable
Date: Tue, 20 Jan 2026 12:38:37 +0000
Message-ID: <481939.patch.bc8127f89822@nixpkgs.nixlore.dev>
In-Reply-To: <481939@nixpkgs.nixlore.dev>
References: <481939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481939/commits/bc8127f8982245027c13361d657c308e0c4bd2bf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that asyncstdlib does not support Python 3.14 yet.[^1]

[^1]: https://github.com/maxfischer2781/asyncstdlib/issues/188#issuecomment-3771752590
---
 pkgs/development/python-modules/asyncstdlib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/asyncstdlib/default.nix b/pkgs/development/python-modules/asyncstdlib/default.nix
index 213840f4d371..a6a11963e9f5 100644
--- a/pkgs/development/python-modules/asyncstdlib/default.nix
+++ b/pkgs/development/python-modules/asyncstdlib/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   flit-core,
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,9 @@ buildPythonPackage rec {
   version = "3.13.1";
   pyproject = true;
 
+  # https://github.com/maxfischer2781/asyncstdlib/issues/189
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "maxfischer2781";
     repo = "asyncstdlib";

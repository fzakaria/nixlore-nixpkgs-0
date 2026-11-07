From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.humanize: remove dependency on pytest-benchmark to reduce closure size
Date: Sat, 07 Nov 2026 02:17:06 +0000
Message-ID: <584239.patch.8b0db4f416e8@nixpkgs.nixlore.dev>
In-Reply-To: <584239@nixpkgs.nixlore.dev>
References: <584239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584239/commits/8b0db4f416e8b32f03559273d006ef6da4c900fb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanize/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
index a2e96f3f01c4..a61ce86b72d3 100644
--- a/pkgs/development/python-modules/humanize/default.nix
+++ b/pkgs/development/python-modules/humanize/default.nix
@@ -39,10 +39,14 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     freezegun
-    pytest-benchmark
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # save compute time
+    "tests/test_benchmarks.py"
+  ];
+
   pythonImportsCheck = [ "humanize" ];
 
   meta = {

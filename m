From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.overturemaps: enable tests
Date: Sun, 19 Jul 2026 00:19:57 +0000
Message-ID: <543365.patch.78b2be91ee11@nixpkgs.nixlore.dev>
In-Reply-To: <543365@nixpkgs.nixlore.dev>
References: <543365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543365/commits/78b2be91ee11bd9f40cf67c4e64672f367c31739
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overturemaps/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
index 039ed509d483..2c49a5341f32 100644
--- a/pkgs/by-name/ov/overturemaps/package.nix
+++ b/pkgs/by-name/ov/overturemaps/package.nix
@@ -35,6 +35,22 @@ python3Packages.buildPythonPackage rec {
 
   pythonImportsCheck = [ "overturemaps" ];
 
+  preCheck = ''
+    substituteInPlace pytest.ini \
+      --replace-fail "testpaths = tests benchmarks" "testpaths = tests"
+  '';
+
+  disabledTestPaths = [
+    # requires network
+    "tests/test_changelog.py"
+    "tests/test_gers.py"
+    "tests/test_releases.py"
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
   meta = {
     description = "Official command-line tool of the Overture Maps Foundation";
     homepage = "https://overturemaps.org/";

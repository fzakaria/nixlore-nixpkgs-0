From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-sqlalchemy-lite: fix build
Date: Mon, 30 Nov 2026 22:29:52 +0000
Message-ID: <595823.patch.4761f65d692d@nixpkgs.nixlore.dev>
In-Reply-To: <595823@nixpkgs.nixlore.dev>
References: <595823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595823/commits/4761f65d692dc831e9f2620f4f7774193eaf01bc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-sqlalchemy-lite/default.nix   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
index fb1ae3e73aac..12ed8eb79f1c 100644
--- a/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
+++ b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
@@ -21,6 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-KX4kpqgvNlcAe4NSWaSkcgtPQINmeQOx46/4uFM8q8A=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit-core<4' flit-core
+  '';
+
   build-system = [ flit-core ];
 
   dependencies = [
@@ -37,6 +42,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # https://github.com/pallets-eco/flask-sqlalchemy-lite/issues/43
+    "tests/test_isolation.py"
+  ];
+
   meta = {
     changelog = "https://github.com/pallets-eco/flask-sqlalchemy-lite/blob/${src.tag}/CHANGES.md";
     description = "Integrate SQLAlchemy with Flask";

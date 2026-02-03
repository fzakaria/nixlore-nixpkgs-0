From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webvtt-py: init at 0.5.1
Date: Tue, 03 Feb 2026 18:32:01 +0000
Message-ID: <486638.patch.762fda21867e@nixpkgs.nixlore.dev>
In-Reply-To: <486638@nixpkgs.nixlore.dev>
References: <486638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486638/commits/762fda21867e34ddeebe60351e6e261ad05869ad
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/webvtt-py/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/webvtt-py/default.nix

diff --git a/pkgs/development/python-modules/webvtt-py/default.nix b/pkgs/development/python-modules/webvtt-py/default.nix
new file mode 100644
index 000000000000..24934cad791c
--- /dev/null
+++ b/pkgs/development/python-modules/webvtt-py/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "webvtt-py";
+  version = "0.5.1";
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "glut23";
+    repo = "webvtt-py";
+    tag = "${version}";
+    hash = "sha256-rsxhZ/O/XAiiQZqdsAfCBg+cdP8Hn56EPbZARkKamdA=";
+  };
+
+  meta = {
+    homepage = "https://webvtt-py.readthedocs.io/";
+    description = "Python library for reading, writing and converting WebVTT caption files.";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ swflint ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2af888ba5d1d..9d73a030d925 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20701,6 +20701,8 @@ self: super: with self; {
 
   webthing-ws = callPackage ../development/python-modules/webthing-ws { };
 
+  webvtt-py = callPackage ../development/python-modules/webvtt-py { };
+
   weconnect = callPackage ../development/python-modules/weconnect { };
 
   weconnect-mqtt = callPackage ../development/python-modules/weconnect-mqtt { };

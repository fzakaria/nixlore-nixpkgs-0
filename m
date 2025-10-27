From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ntfy-webpush: init at 0.1.3
Date: Mon, 27 Oct 2025 21:25:03 +0000
Message-ID: <456300.patch.3e1cc243dbd2@nixpkgs.nixlore.dev>
In-Reply-To: <456300@nixpkgs.nixlore.dev>
References: <456300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456300/commits/3e1cc243dbd276d98625e9a4fdf4c4da5af07f5a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy/package.nix              |  2 -
 pkgs/by-name/nt/ntfy/webpush.nix              | 44 -------------------
 .../python-modules/ntfy-webpush/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 46 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/nt/ntfy/webpush.nix
 create mode 100644 pkgs/development/python-modules/ntfy-webpush/default.nix

diff --git a/pkgs/by-name/nt/ntfy/package.nix b/pkgs/by-name/nt/ntfy/package.nix
index 5d2d50e9ae06..4e2d069ea8ff 100644
--- a/pkgs/by-name/nt/ntfy/package.nix
+++ b/pkgs/by-name/nt/ntfy/package.nix
@@ -16,8 +16,6 @@ let
   python = python3.override {
     self = python;
     packageOverrides = self: super: {
-      ntfy-webpush = self.callPackage ./webpush.nix { };
-
       # databases, on which slack-sdk depends, is incompatible with SQLAlchemy 2.0
       sqlalchemy = super.sqlalchemy_1_4;
     };
diff --git a/pkgs/by-name/nt/ntfy/webpush.nix b/pkgs/by-name/nt/ntfy/webpush.nix
deleted file mode 100644
index 9c7adcad3981..000000000000
--- a/pkgs/by-name/nt/ntfy/webpush.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pywebpush,
-  py-vapid,
-}:
-
-buildPythonPackage rec {
-  pname = "ntfy-webpush";
-  version = "0.1.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "dschep";
-    repo = "ntfy-webpush";
-    rev = "v${version}";
-    sha256 = "1dxlvq3glf8yjkn1hdk89rx1s4fi9ygg46yn866a9v7a5a83zx2n";
-  };
-
-  postPatch = ''
-    # break dependency loop
-    substituteInPlace setup.py \
-      --replace-fail "'ntfy', " ""
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pywebpush
-    py-vapid
-  ];
-
-  # no tests, just a script
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Cloudbell webpush notification support for ntfy";
-    homepage = "https://dschep.github.io/ntfy-webpush/";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/ntfy-webpush/default.nix b/pkgs/development/python-modules/ntfy-webpush/default.nix
new file mode 100644
index 000000000000..0aed4f2c10b8
--- /dev/null
+++ b/pkgs/development/python-modules/ntfy-webpush/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pywebpush,
+  py-vapid,
+}:
+
+buildPythonPackage rec {
+  pname = "ntfy-webpush";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dschep";
+    repo = "ntfy-webpush";
+    tag = "v${version}";
+    hash = "sha256-VvQ/kCrq7KSMQdYb8p5P0REdek5oNhjslB45+gbetLc=";
+  };
+
+  postPatch = ''
+    # break dependency loop
+    substituteInPlace setup.py \
+      --replace-fail "'ntfy', " ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pywebpush
+    py-vapid
+  ];
+
+  # no tests, just a script
+  doCheck = false;
+
+  meta = {
+    description = "Cloudbell webpush notification support for ntfy";
+    homepage = "https://dschep.github.io/ntfy-webpush/";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a65855a2a2aa..afe90b42eb29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10700,6 +10700,8 @@ self: super: with self; {
 
   ntc-templates = callPackage ../development/python-modules/ntc-templates { };
 
+  ntfy-webpush = callPackage ../development/python-modules/ntfy-webpush { };
+
   ntplib = callPackage ../development/python-modules/ntplib { };
 
   nuclear = callPackage ../development/python-modules/nuclear { };

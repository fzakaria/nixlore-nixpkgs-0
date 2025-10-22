From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pyglossary-gui: init at 5.1.1
Date: Wed, 22 Oct 2025 08:05:20 +0000
Message-ID: <454478.patch.97354a1b5a9c@nixpkgs.nixlore.dev>
In-Reply-To: <454478@nixpkgs.nixlore.dev>
References: <454478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454478/commits/97354a1b5a9cb3d6f2459470e6b9d22fb7a996fe
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyglossary-gui/package.nix    |  9 +++++++++
 .../python-modules/pyglossary/default.nix     | 19 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/py/pyglossary-gui/package.nix

diff --git a/pkgs/by-name/py/pyglossary-gui/package.nix b/pkgs/by-name/py/pyglossary-gui/package.nix
new file mode 100644
index 000000000000..b9f68d286190
--- /dev/null
+++ b/pkgs/by-name/py/pyglossary-gui/package.nix
@@ -0,0 +1,9 @@
+{
+  python3,
+}:
+
+python3.pkgs.toPythonApplication (
+  python3.pkgs.pyglossary.override {
+    enableGui = true;
+  }
+)
diff --git a/pkgs/development/python-modules/pyglossary/default.nix b/pkgs/development/python-modules/pyglossary/default.nix
index eb52c2d127c8..9f9012c06d4a 100644
--- a/pkgs/development/python-modules/pyglossary/default.nix
+++ b/pkgs/development/python-modules/pyglossary/default.nix
@@ -10,9 +10,17 @@
   # tests
   versionCheckHook,
 
+  # nativeBuildInputs for GUI
+  gobject-introspection,
+  wrapGAppsHook3,
+
   # dependencies (required for most functionality)
   pyicu,
   lxml,
+  enableGui ? false,
+  # for GUI only
+  pygobject3,
+  gtk3,
 }:
 
 buildPythonPackage rec {
@@ -38,11 +46,22 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
+  ]
+  ++ lib.optionals enableGui [
+    gobject-introspection
+    wrapGAppsHook3
   ];
 
   dependencies = [
     pyicu
     lxml
+  ]
+  ++ lib.optionals enableGui [
+    pygobject3
+  ];
+
+  buildInputs = lib.optionals enableGui [
+    gtk3
   ];
 
   # Many issues with the tests: They require `cd tests` in `preCheck`; Some of

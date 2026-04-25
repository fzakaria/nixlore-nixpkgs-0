From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.runtype: init at version 0.5.3
Date: Sat, 25 Apr 2026 13:57:42 +0000
Message-ID: <513379.patch.f448d919d745@nixpkgs.nixlore.dev>
In-Reply-To: <513379@nixpkgs.nixlore.dev>
References: <513379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513379/commits/f448d919d745490ce942dea9f94f6030ca8b41f9
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation for change: I needed to use runtype as a dependency for
another package and noticed it wasn't in nixpkgs. Runtype is a
python module containing utilities for run-time type validation and
multiple dispatch.
Release notes: https://github.com/erezsh/runtype/releases/tag/0.5.3
---
 .../python-modules/runtype/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/runtype/default.nix

diff --git a/pkgs/development/python-modules/runtype/default.nix b/pkgs/development/python-modules/runtype/default.nix
new file mode 100644
index 000000000000..51299dde3c44
--- /dev/null
+++ b/pkgs/development/python-modules/runtype/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+buildPythonPackage (finalAttrs: {
+  name = "runtype";
+  version = "0.5.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "erezsh";
+    repo = "runtype";
+    tag = finalAttrs.version;
+    hash = "sha256-HGYQsunqewuxmdj9kaRZDZxUOf6hRqBySCq4bdxQ3v4=";
+  };
+
+  pyproject = true;
+  build-system = [
+    poetry-core
+  ];
+
+  pythonImportsCheck = [ "runtype" ];
+
+  meta = {
+    description = "Utilities for run-time type validation and multiple dispatch";
+    homepage = "https://github.com/erezsh/runtype";
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f0451578dbf..59611c41a313 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18016,6 +18016,8 @@ self: super: with self; {
 
   runstats = callPackage ../development/python-modules/runstats { };
 
+  runtype = callPackage ../development/python-modules/runtype { };
+
   russound = callPackage ../development/python-modules/russound { };
 
   rustworkx = callPackage ../development/python-modules/rustworkx { };

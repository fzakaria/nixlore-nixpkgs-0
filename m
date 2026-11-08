From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{pycsdr,pydigiham}: fix build with GCC 16
Date: Sun, 08 Nov 2026 12:57:56 +0000
Message-ID: <584938.patch.9a89501af265@nixpkgs.nixlore.dev>
In-Reply-To: <584938@nixpkgs.nixlore.dev>
References: <584938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584938/commits/9a89501af26581f5ab025c4e677724f25e60773b
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/pycsdr/default.nix    | 5 +++++
 pkgs/development/python-modules/pydigiham/default.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pycsdr/default.nix b/pkgs/development/python-modules/pycsdr/default.nix
index 9ef200271b37..7fef6b2f395a 100644
--- a/pkgs/development/python-modules/pycsdr/default.nix
+++ b/pkgs/development/python-modules/pycsdr/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage rec {
     hash = "sha256-OzkH1L9bFXf+kK8OPjRXpGz+fPCs67spJfXyV28NWWQ=";
   };
 
+  postPatch = ''
+    substituteInPlace src/pycsdr.cpp \
+      --replace-fail "PyModuleDef_HEAD_INIT," ".m_base = PyModuleDef_HEAD_INIT,"
+  '';
+
   propagatedBuildInputs = [ csdr ];
 
   # has no tests
diff --git a/pkgs/development/python-modules/pydigiham/default.nix b/pkgs/development/python-modules/pydigiham/default.nix
index 779766c95636..b09fcec11df0 100644
--- a/pkgs/development/python-modules/pydigiham/default.nix
+++ b/pkgs/development/python-modules/pydigiham/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-QenoMyVFs8MEDPoMV6TT6XfzktfN/gAMIHR0Scq11wk=";
   };
 
+  postPatch = ''
+    substituteInPlace src/modules.cpp \
+      --replace-fail "PyModuleDef_HEAD_INIT," ".m_base = PyModuleDef_HEAD_INIT,"
+  '';
+
   propagatedBuildInputs = [ digiham ];
   buildInputs = [
     codecserver

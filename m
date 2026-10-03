From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.exhale: init at 0.3.7
Date: Sat, 03 Oct 2026 08:05:58 +0000
Message-ID: <569704.patch.e730d00f9aa1@nixpkgs.nixlore.dev>
In-Reply-To: <569704@nixpkgs.nixlore.dev>
References: <569704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569704/commits/e730d00f9aa128c2a2aed75c9b6e27290491830d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exhale/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/exhale/default.nix

diff --git a/pkgs/development/python-modules/exhale/default.nix b/pkgs/development/python-modules/exhale/default.nix
new file mode 100644
index 000000000000..228011e0bbce
--- /dev/null
+++ b/pkgs/development/python-modules/exhale/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  breathe,
+  sphinx,
+  beautifulsoup4,
+  lxml,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "exhale";
+  version = "0.3.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "svenevs";
+    repo = "exhale";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I7Q2vKLT/h35xX87FugyvxSTESnO3+LFLUX9kZOPI0I=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    breathe
+    sphinx
+    beautifulsoup4
+    lxml
+    six
+  ];
+
+  pythonImportsCheck = [
+    "exhale"
+  ];
+
+  meta = {
+    description = "Automatic C++ library api documentation generation: breathe doxygen in and exhale it out";
+    homepage = "https://github.com/svenevs/exhale";
+    changelog = "https://github.com/svenevs/exhale/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb7a7171c530..6bec266f6479 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5763,6 +5763,8 @@ self: super: with self; {
 
   executorch = callPackage ../development/python-modules/executorch { };
 
+  exhale = callPackage ../development/python-modules/exhale { };
+
   exif = callPackage ../development/python-modules/exif { };
 
   exifread = callPackage ../development/python-modules/exifread { };

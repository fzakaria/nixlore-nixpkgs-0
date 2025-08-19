From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyan3: init at v1.2.0
Date: Tue, 19 Aug 2025 13:59:24 +0000
Message-ID: <435004.patch.92ab18a0a308@nixpkgs.nixlore.dev>
In-Reply-To: <435004@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004/commits/92ab18a0a308c3de41a713394a2d2e1d523ffa6b
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyan3/default.nix          | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyan3/default.nix

diff --git a/pkgs/development/python-modules/pyan3/default.nix b/pkgs/development/python-modules/pyan3/default.nix
new file mode 100644
index 000000000000..b957e2adeaa9
--- /dev/null
+++ b/pkgs/development/python-modules/pyan3/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  jinja2,
+  setuptools,
+}:
+
+let
+  version = "v1.2.0";
+in
+buildPythonPackage {
+  pname = "pyan3";
+  pyproject = true;
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Technologicat";
+    repo = "pyan";
+    tag = version;
+    hash = "sha256-v+wszUOCib/8962dnNWwtD0saF9NsNSBQ154lovox4w=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ jinja2 ];
+
+  pythonImportsCheck = [ "pyan" ];
+
+  meta = {
+    description = "Static call graph generator. The official Python 3 version.";
+    homepage = "https://github.com/Technologicat/pyan";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ johnrichardrinehart ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f0fa61be522..2467f9ed6222 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12433,6 +12433,8 @@ self: super: with self; {
 
   pyaml-env = callPackage ../development/python-modules/pyaml-env { };
 
+  pyan3 = callPackage ../development/python-modules/pyan3 { };
+
   pyannotate = callPackage ../development/python-modules/pyannotate { };
 
   pyannote-audio = callPackage ../development/python-modules/pyannote-audio { };

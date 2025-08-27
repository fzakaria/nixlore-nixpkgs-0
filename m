From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.knowit: init at 0.5.11
Date: Wed, 27 Aug 2025 03:36:37 +0000
Message-ID: <437373.patch.272467ba0427@nixpkgs.nixlore.dev>
In-Reply-To: <437373@nixpkgs.nixlore.dev>
References: <437373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437373/commits/272467ba042794e808e9839097c0b723d7b66234
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/knowit/default.nix         | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/knowit/default.nix

diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix
new file mode 100644
index 000000000000..c4c49ebddf0f
--- /dev/null
+++ b/pkgs/development/python-modules/knowit/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchzip,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  babelfish,
+  enzyme,
+  pymediainfo,
+  pyyaml,
+  trakit,
+  pint,
+
+  # nativeCheckInputs
+  pytestCheckHook,
+  ffmpeg,
+  mediainfo,
+  mkvtoolnix,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "knowit";
+  version = "0.5.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ratoaq2";
+    repo = "knowit";
+    tag = version;
+    hash = "sha256-JqzCLdXEWZyvqXpeTJRW0zhY+wVcHLuBYrJbuSqfgkg=";
+  };
+
+  matroska_test_zip = fetchzip {
+    url = "http://downloads.sourceforge.net/project/matroska/test_files/matroska_test_w1_1.zip";
+    hash = "sha256-X8gIfDj2iP043kjO3yqxuIgn8mZMX7XaqzhQ7CTLUhc=";
+    stripRoot = false;
+  };
+
+  postPatch = ''
+    mkdir -p tests/data/videos
+    cp ${matroska_test_zip}/*.mkv tests/data/videos/
+  '';
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    babelfish
+    enzyme
+    pymediainfo
+    pyyaml
+    trakit
+  ];
+
+  optional-dependencies = {
+    pint = [
+      pint
+    ];
+  };
+
+  pythonImportsCheck = [
+    "knowit"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ffmpeg
+    mediainfo
+    mkvtoolnix
+    requests
+  ];
+
+  meta = {
+    changelog = "https://github.com/ratoaq2/knowit/releases/tag/${src.tag}";
+    description = "Extract metadata from media files";
+    homepage = "https://github.com/ratoaq2/knowit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iynaix ];
+    mainProgram = "knowit";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 478a19181288..955852a5dce1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7850,6 +7850,8 @@ self: super: with self; {
 
   knot-floer-homology = callPackage ../development/python-modules/knot-floer-homology { };
 
+  knowit = callPackage ../development/python-modules/knowit { };
+
   knx-frontend = callPackage ../development/python-modules/knx-frontend { };
 
   kokoro = callPackage ../development/python-modules/kokoro { };

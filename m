From: "Antoine Pietri" <antoine.pietri1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.dl-translate: init at 0.3.1
Date: Wed, 11 Nov 2026 18:56:12 +0000
Message-ID: <586862.patch.905b476b6d9e@nixpkgs.nixlore.dev>
In-Reply-To: <586862@nixpkgs.nixlore.dev>
References: <586862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586862/commits/905b476b6d9e152de2e76bad7b332ac72ce67a6a
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity CLI (Gemini 4 Carbon)
---
 .../python-modules/dl-translate/default.nix   | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/dl-translate/default.nix

diff --git a/pkgs/development/python-modules/dl-translate/default.nix b/pkgs/development/python-modules/dl-translate/default.nix
new file mode 100644
index 000000000000..d1c547097dd9
--- /dev/null
+++ b/pkgs/development/python-modules/dl-translate/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  protobuf,
+  sentencepiece,
+  torch,
+  tqdm,
+  transformers,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dl-translate";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xhluca";
+    repo = "dl-translate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vAEdh9iTmZJar8nzi7jCResqA/Qmurn5BghnM+TgnmQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    protobuf
+    sentencepiece
+    torch
+    tqdm
+    transformers
+  ];
+
+  pythonImportsCheck = [ "dl_translate" ];
+
+  # tests require model downloads
+  doCheck = false;
+
+  meta = {
+    description = "Deep learning-based translation library built on Huggingface transformers";
+    homepage = "https://github.com/xhluca/dl-translate";
+    changelog = "https://github.com/xhluca/dl-translate/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ seirl ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62b3f4cb7fec..b382788ce2d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5074,6 +5074,8 @@ self: super: with self; {
 
   dkimpy = callPackage ../development/python-modules/dkimpy { };
 
+  dl-translate = callPackage ../development/python-modules/dl-translate { };
+
   dlib = callPackage ../development/python-modules/dlib { inherit (pkgs) dlib; };
 
   dlinfo = callPackage ../development/python-modules/dlinfo { };

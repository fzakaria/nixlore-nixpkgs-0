From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Package.birdnet: init at 0.2.16
Date: Thu, 14 May 2026 16:33:19 +0000
Message-ID: <520144.patch.f9ba059e1c84@nixpkgs.nixlore.dev>
In-Reply-To: <520144@nixpkgs.nixlore.dev>
References: <520144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520144/commits/f9ba059e1c84c1092dc5181429bfb26e1e122ed0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/birdnet/default.nix        | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/birdnet/default.nix

diff --git a/pkgs/development/python-modules/birdnet/default.nix b/pkgs/development/python-modules/birdnet/default.nix
new file mode 100644
index 000000000000..df068a6fab3c
--- /dev/null
+++ b/pkgs/development/python-modules/birdnet/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  buildPythonPackage,
+  pytestCheckHook,
+  setuptools,
+  soundfile,
+  scipy,
+  ordered-set,
+  tqdm,
+  numpy,
+  pandas,
+  psutil,
+  pyarrow,
+  kagglehub,
+  tensorflow,
+  pytest-cov-stub,
+  pytest-xdist,
+  pytest-timeout,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "birdnet";
+  version = "0.2.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "birdnet-team";
+    repo = "birdnet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xHXuo50rx+xQoyWgr06VXkL2CnZhfvRqwzqeAcj8d9g=";
+  };
+
+  __structuredAttrs = true;
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  dependencies = [
+    soundfile
+    scipy
+    ordered-set
+    tqdm
+    numpy
+    pandas
+    psutil
+    pyarrow
+    kagglehub
+    tensorflow
+  ];
+
+  # Tries to download model weights during tests
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  checkInputs = [
+    pytest-cov-stub
+    pytest-xdist
+    pytest-timeout
+  ];
+
+  pythonImportsCheck = [
+    "birdnet"
+  ];
+
+  meta = {
+    homepage = "https://birdnet.cornell.edu/birdnet";
+    downloadPage = "https://github.com/birdnet-team/birdnet/releases";
+    changelog = "https://github.com/birdnet-team/birdnet/releases/tag/v${finalAttrs.version}";
+    license = [
+      lib.licenses.mit
+    ];
+    maintainers = [
+      lib.maintainers.RossSmyth
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93360c36724f..c0a7df288fa2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2098,6 +2098,8 @@ self: super: with self; {
 
   birch = callPackage ../development/python-modules/birch { };
 
+  birdnet = callPackage ../development/python-modules/birdnet { };
+
   bitarray = callPackage ../development/python-modules/bitarray { };
 
   bitbox02 = callPackage ../development/python-modules/bitbox02 { };

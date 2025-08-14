From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.noisereduce: init at 3.0.3
Date: Thu, 14 Aug 2025 06:34:25 +0000
Message-ID: <433574.patch.faaffe3701a3@nixpkgs.nixlore.dev>
In-Reply-To: <433574@nixpkgs.nixlore.dev>
References: <433574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433574/commits/faaffe3701a3de2fff37b209c6ae1b6e84036436
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noise reduction using spectral gating (speech, bioacoustics, audio,
time-domain signals

https://github.com/timsainb/noisereduce
---
 .../python-modules/noisereduce/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/noisereduce/default.nix

diff --git a/pkgs/development/python-modules/noisereduce/default.nix b/pkgs/development/python-modules/noisereduce/default.nix
new file mode 100644
index 000000000000..8ceb9cccd102
--- /dev/null
+++ b/pkgs/development/python-modules/noisereduce/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  joblib,
+  matplotlib,
+  numpy,
+  pytestCheckHook,
+  scipy,
+  setuptools,
+  torch,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "noisereduce";
+  version = "3.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "timsainb";
+    repo = "noisereduce";
+    tag = "v${version}";
+    hash = "sha256-CMXbl+9L01rtsD8BZ3nNomacsChy/1EGdUdWz7Ytbjk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    joblib
+    matplotlib
+    numpy
+    scipy
+    tqdm
+  ];
+
+  optional-dependencies = {
+    PyTorch = [ torch ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "noisereduce" ];
+
+  meta = {
+    description = "Noise reduction using spectral gating (speech, bioacoustics, audio, time-domain signals";
+    homepage = "https://github.com/timsainb/noisereduce";
+    changelog = "https://github.com/timsainb/noisereduce/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 075037751fe6..f9ceed7ec431 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10467,6 +10467,8 @@ self: super: with self; {
 
   noiseprotocol = callPackage ../development/python-modules/noiseprotocol { };
 
+  noisereduce = callPackage ../development/python-modules/noisereduce { };
+
   nomadnet = callPackage ../development/python-modules/nomadnet { };
 
   nominal = callPackage ../development/python-modules/nominal { };

From: =?utf-8?q?C=C3=A9dric_Prezelin?= <cedric.prezelin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pyrnnoise: init at 0.4.5
Date: Sat, 25 Jul 2026 23:34:34 +0000
Message-ID: <545786.patch.92a137d666fe@nixpkgs.nixlore.dev>
In-Reply-To: <545786@nixpkgs.nixlore.dev>
References: <545786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545786/commits/92a137d666fe1487e7cf0da806238485d9825507
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../python-modules/pyrnnoise/default.nix      | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrnnoise/default.nix

diff --git a/pkgs/development/python-modules/pyrnnoise/default.nix b/pkgs/development/python-modules/pyrnnoise/default.nix
new file mode 100644
index 000000000000..a28baee63fdb
--- /dev/null
+++ b/pkgs/development/python-modules/pyrnnoise/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rnnoise,
+  stdenv,
+  python,
+  setuptools,
+  audiolab,
+  click,
+  matplotlib,
+  numpy,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyrnnoise";
+  version = "0.4.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pengzhendong";
+    repo = "pyrnnoise";
+    rev = "fe603b252ccc7d3bacadb77d6ab766c48acc6fce";
+    hash = "sha256-oQa7Se6debpG8Vwsu+gcOCwLdQ+RwfnQCFGrNyekoYc=";
+  };
+
+  postPatch = ''
+    echo ${finalAttrs.version} > VERSION
+    substituteInPlace setup.py \
+      --replace-fail "from wheel.bdist_wheel import bdist_wheel" \
+        "from setuptools.command.bdist_wheel import bdist_wheel"
+    substituteInPlace pyrnnoise/rnnoise.py \
+      --replace-fail 'os.path.join(os.path.dirname(__file__), "librnnoise.dylib")' \
+        '"${lib.getLib rnnoise}/lib/librnnoise${stdenv.hostPlatform.extensions.sharedLibrary}"' \
+      --replace-fail 'os.path.join(os.path.dirname(__file__), "librnnoise.so")' \
+        '"${lib.getLib rnnoise}/lib/librnnoise${stdenv.hostPlatform.extensions.sharedLibrary}"'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    audiolab
+    click
+    matplotlib
+    numpy
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "pyrnnoise" ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    ${python.interpreter} - <<'PY'
+    import numpy as np
+    from pyrnnoise import rnnoise
+
+    assert rnnoise.lib._name == "${lib.getLib rnnoise}/lib/librnnoise${stdenv.hostPlatform.extensions.sharedLibrary}"
+    for channels in (1, 2):
+        states = [rnnoise.create() for _ in range(channels)]
+        assert all(states)
+        try:
+            rng = np.random.default_rng(0)
+            for _ in range(3):
+                frame = rng.integers(-10000, 10000, (channels, rnnoise.FRAME_SIZE), dtype=np.int16)
+                output, probability = rnnoise.process_frame(states, frame)
+                assert output.shape == frame.shape
+                assert output.dtype == frame.dtype
+                assert np.isfinite(output).all()
+                assert np.all((0 <= probability) & (probability <= 1))
+        finally:
+            for state in states:
+                rnnoise.destroy(state)
+    PY
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Python bindings for RNNoise";
+    homepage = "https://github.com/pengzhendong/pyrnnoise";
+    license = [
+      lib.licenses.asl20
+      lib.licenses.bsd3
+    ];
+    maintainers = with lib.maintainers; [ Tenshock ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87a7d2caf6b7..1004932c80bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16081,6 +16081,8 @@ self: super: with self; {
 
   pyrmvtransport = callPackage ../development/python-modules/pyrmvtransport { };
 
+  pyrnnoise = callPackage ../development/python-modules/pyrnnoise { };
+
   pyro-api = callPackage ../development/python-modules/pyro-api { };
 
   pyro-ppl = callPackage ../development/python-modules/pyro-ppl { };

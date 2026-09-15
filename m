From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.mjlab: init at 1.6.0
Date: Tue, 15 Sep 2026 20:35:13 +0000
Message-ID: <563697.patch.a12d4729fa91@nixpkgs.nixlore.dev>
In-Reply-To: <563697@nixpkgs.nixlore.dev>
References: <563697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563697/commits/a12d4729fa91039fc6236b5690c91e21327c2896
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mjlab/default.nix          | 113 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/development/python-modules/mjlab/default.nix

diff --git a/pkgs/development/python-modules/mjlab/default.nix b/pkgs/development/python-modules/mjlab/default.nix
new file mode 100644
index 000000000000..7cdeece493a3
--- /dev/null
+++ b/pkgs/development/python-modules/mjlab/default.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  imageio-ffmpeg,
+  mediapy,
+  mjviser,
+  mujoco,
+  mujoco-warp,
+  numpy,
+  onnxscript,
+  prettytable,
+  rsl-rl-lib,
+  scipy,
+  tensorboard,
+  tensordict,
+  torch,
+  torchrunx,
+  tqdm,
+  trimesh,
+  tyro,
+  viser,
+  wandb,
+  warp-lang,
+  nix-update-script,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mjlab";
+  version = "1.6.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mujocolab";
+    repo = "mjlab";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nB+FopWsK7Q7g6Ygv0prInvrLfVHx1qK+FLFZQyo/HE=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"uv_build>=' '"uv_build"] #'
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    imageio-ffmpeg
+    mediapy
+    mjviser
+    mujoco
+    mujoco-warp
+    numpy
+    onnxscript
+    prettytable
+    rsl-rl-lib
+    scipy
+    tensorboard
+    tensordict
+    torch
+    torchrunx
+    tqdm
+    trimesh
+    tyro
+    viser
+    wandb
+    warp-lang
+  ];
+
+  optional-dependencies = {
+    cpu = [
+      torch
+    ];
+    cu128 = [
+      torch
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  # everything segfault when triton llvm and warp-lang llvm are together
+  preInstallCheck = ''
+    export PYTHONPATH=$(echo "$PYTHONPATH" | tr ':' '\n' | grep -v 'triton' | tr '\n' ':')
+  '';
+
+  disabledTests = [
+    # https://github.com/google/mediapy/pull/88 + something else wrong in mediapy API
+    "test_step_trigger_writes_video"
+  ];
+
+  pythonImportsCheck = [
+    "mjlab"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Isaac Lab API, powered by MuJoCo-Warp, for RL and robotics research";
+    homepage = "https://github.com/mujocolab/mjlab";
+    changelog = "https://github.com/mujocolab/mjlab/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a5f69ae2a4fa..dac44b2ca0ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10924,6 +10924,8 @@ self: super: with self; {
 
   mizani = callPackage ../development/python-modules/mizani { };
 
+  mjlab = callPackage ../development/python-modules/mjlab { };
+
   mjviser = callPackage ../development/python-modules/mjviser { };
 
   mkdocs = callPackage ../development/python-modules/mkdocs { };

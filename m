From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] deep-live-cam: init at 2.6 and init dependencies
Date: Mon, 02 Mar 2026 23:39:54 +0000
Message-ID: <496013.patch.db40e5258b76@nixpkgs.nixlore.dev>
In-Reply-To: <496013@nixpkgs.nixlore.dev>
References: <496013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496013/commits/db40e5258b76610e3a0f41b660b0d6af2275f918
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Additional dependencies initialized/packaged in this pull request**

- `basicsr` at `1.4.2` -> Open Source Image and Video Restoration Toolbox for Super-resolution, Denoise, Deblurring, etc.
- `comtypes` at `1.1.7` -> A pure Python, lightweight COM client and server framework, based on the ctypes Python FFI package.
- `facexlib` at `0.2.5` -> FaceXlib aims at providing ready-to-use face-related functions based on current STOA open-source methods.
- `gfpgan` at `1.3.8` -> GFPGAN aims at developing Practical Algorithms for Real-world Face Restoration.
- `opennsfw2` at `0.10.2` -> Keras implementation of the Yahoo Open-NSFW model
- `pygrabber` at `0.2` -> Python library that enables you to use video cameras from Python on Windows
---
 pkgs/by-name/de/deep-live-cam/package.nix     | 200 ++++++++++++++++++
 .../python-modules/basicsr/default.nix        |  86 ++++++++
 .../python-modules/comtypes/default.nix       |  44 ++++
 .../python-modules/facexlib/default.nix       |  67 ++++++
 .../python-modules/gfpgan/default.nix         |  77 +++++++
 .../python-modules/opennsfw2/default.nix      |  69 ++++++
 .../python-modules/pygrabber/default.nix      |  52 +++++
 pkgs/top-level/python-packages.nix            |  41 ++++
 8 files changed, 636 insertions(+)
 create mode 100644 pkgs/by-name/de/deep-live-cam/package.nix
 create mode 100644 pkgs/development/python-modules/basicsr/default.nix
 create mode 100644 pkgs/development/python-modules/comtypes/default.nix
 create mode 100644 pkgs/development/python-modules/facexlib/default.nix
 create mode 100644 pkgs/development/python-modules/gfpgan/default.nix
 create mode 100644 pkgs/development/python-modules/opennsfw2/default.nix
 create mode 100644 pkgs/development/python-modules/pygrabber/default.nix

diff --git a/pkgs/by-name/de/deep-live-cam/package.nix b/pkgs/by-name/de/deep-live-cam/package.nix
new file mode 100644
index 000000000000..e57e725431f9
--- /dev/null
+++ b/pkgs/by-name/de/deep-live-cam/package.nix
@@ -0,0 +1,200 @@
+{
+  basicsr ? python312Packages.basicsr,
+  config,
+  customtkinter,
+  cv2-enumerate-cameras,
+  fetchFromGitHub,
+  fetchurl,
+  gfpgan,
+  insightface,
+  lib,
+  numpy,
+  onnx,
+  onnxruntime,
+  opencv-python,
+  opencv-python-withCuda,
+  opennsfw2,
+  pillow,
+  protobuf,
+  psutil,
+  pygrabber,
+  python312Packages,
+  setuptools,
+  tensorflow,
+  tensorflowWithCuda,
+  tk,
+  tkinter,
+  torch,
+  torchWithCuda,
+  torchvision,
+  torchvisionWithCuda,
+  typing-extensions,
+  wheel,
+}:
+let
+  /**
+    TODO: maybe update following preexisting packages to be aware of `config.cudaSupport`
+  */
+  albucore-withCuda = python312Packages.albucore.override {
+    opencv-python = opencv-python-withCuda;
+  };
+  albumentations-withCuda = python312Packages.albumentations.override {
+    opencv-python = opencv-python-withCuda;
+    albucore = albucore-withCuda;
+  };
+  insightface-withCuda = python312Packages.insightface.override {
+    albumentations = albumentations-withCuda;
+    opencv4 = python312Packages.opencv4Full;
+  };
+
+  huggingface =
+    let
+      git-hash = "9c262a23b944b4dc74fcf3643e56f4fdab6212b5";
+    in
+    {
+      ## Wanted by CPU and maybe other `--run` runners?
+      hacksider.deep-live-cam.GFPGAN = fetchurl {
+        url = "https://huggingface.co/hacksider/deep-live-cam/resolve/${git-hash}/GFPGANv1.4.pth";
+        hash = "sha256-4s1HA6sU9NAf0Tg6iosmb5pYM9rO6OannTvyGhtr5a0=";
+        meta = {
+          license = lib.licenses.gpl3;
+        };
+      };
+
+      ## Wanted by CPU and maybe other `--run` runners?
+      hacksider.deep-live-cam.inswapper_128_fp16 = fetchurl {
+        url = "https://huggingface.co/hacksider/deep-live-cam/resolve/${git-hash}/inswapper_128_fp16.onnx";
+        hash = "sha256-bVGpJ4ofZQz/78GLpT84vydpv0u/+JJngiz3KUX4o4s=";
+        meta = {
+          license = lib.licenses.gpl3;
+        };
+      };
+
+      ## Wanted by Cuda?
+      hacksider.deep-live-cam.inswapper_128 = fetchurl {
+        url = "https://huggingface.co/hacksider/deep-live-cam/resolve/${git-hash}/inswapper_128.onnx";
+        hash = "sha256-5KPwjHU8ty0E4Qqg99vj3uu/OVZ9Tq1tzgjpiqSeFq8=";
+        meta = {
+          license = lib.licenses.gpl3;
+        };
+      };
+    };
+in
+python312Packages.buildPythonApplication (finalAttrs: {
+  pname = "deep-live-cam";
+  version = "2.6";
+
+  src = fetchFromGitHub {
+    owner = "hacksider";
+    repo = "Deep-Live-Cam";
+
+    # tag = finalAttrs.version;
+    # hash = "sha256-zLRGRuQShXNY/ILeSgBfp/MxJVyVhZIylj/Z/w/8LME=";
+
+    rev = "d0f81ed755f154dea73355d724fd6a55b9feabbd";
+    hash = "sha256-sTtmnAAP6DWtVwjdb0ayXBpOhQ4pd2JuAg3nkbLuGNI=";
+  };
+
+  doCheck = false;
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    basicsr
+    customtkinter
+    cv2-enumerate-cameras
+    gfpgan
+    numpy
+    onnx
+    onnxruntime
+    opennsfw2
+    pillow
+    protobuf
+    psutil
+    pygrabber
+    tk
+    tkinter
+    typing-extensions
+  ]
+  ++ lib.lists.optionals (!config.cudaSupport) [
+    insightface
+    opencv-python
+    tensorflow
+    torch
+    torchvision
+  ]
+  ++ lib.lists.optionals config.cudaSupport [
+    insightface-withCuda
+    opencv-python-withCuda
+    tensorflowWithCuda
+    torchWithCuda
+    torchvisionWithCuda
+  ];
+
+  preBuild = ''
+    ## TODO: consider pinning versions to what `requirements.txt` prescribes
+    sed -i "{
+      s#^.*--extra-index-url.*##g;
+      s#^.*git+https://.*##g;
+      s#numpy.*#numpy#g;
+      s#opencv-python.*#opencv-python#g;
+      s#cv2_enumerate_cameras.*#cv2_enumerate_cameras#g;
+      # s#insightface.*##g;
+      s#onnx.*#onnx#g;
+      s#psutil.*#psutil#g;
+      s#tk.*#tkinter#g;
+      s#pillow.*#pillow#g;
+      s#onnxruntime-gpu.*#onnxruntime#g;
+      s#protobuf.*#protobuf#g;
+    }" requirements.txt;
+
+    ## See -> https://github.com/pypa/setuptools/blob/fec08a87e69f296e85f89aad82ca49f45833adbd/docs/userguide/package_discovery.rst#src-layout
+    mkdir ./src;
+    touch ./src/__init__.py;
+    mv run.py tkinter_fix.py modules ./src/;
+
+    tee setup.py <<'EOF'
+    from setuptools import setup
+
+    with open('requirements.txt') as f:
+        install_requires = f.read().splitlines()
+
+    setup(
+        name='${finalAttrs.pname}',
+        version='${finalAttrs.version}',
+        author='${finalAttrs.src.owner}',
+        description='${finalAttrs.meta.description}',
+        install_requires=install_requires,
+        scripts=[ 'src/run.py' ],
+    )
+    EOF
+  '';
+
+  postInstall =
+    let
+      models-dir = "$out/lib/python3.12/site-packages/models";
+      modules-dir = "$out/lib/python3.12/site-packages/modules";
+    in
+    ''
+      install -Dm444 ${huggingface.hacksider.deep-live-cam.GFPGAN} -T ${models-dir}/GFPGANv1.4.pth;
+      install -Dm444 ${huggingface.hacksider.deep-live-cam.inswapper_128} -T ${models-dir}/inswapper_128.onnx;
+      install -Dm444 ${huggingface.hacksider.deep-live-cam.inswapper_128_fp16} -T ${models-dir}/inswapper_128_fp16.onnx;
+      install -Dm444 ${huggingface.hacksider.deep-live-cam.inswapper_128_fp16} -T ${models-dir}/processors/frame/inswapper_128_fp16.onnx;
+      install -Dm444 ./src/modules/ui.json -t ${modules-dir};
+    '';
+
+  meta = {
+    changelog = "https://github.com/hacksider/Deep-Live-Cam/releases/tag/${finalAttrs.version}";
+    description = "real time face swap and one-click video deepfake with only a single image";
+    homepage = "https://github.com/hacksider/Deep-Live-Cam/tree/${finalAttrs.version}";
+    ## TODO: maybe double-check license is restricted to only AGPL v3
+    license = with lib.licenses; [ agpl3Only ];
+    maintainers = with lib.maintainers; [
+      S0AndS0
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/basicsr/default.nix b/pkgs/development/python-modules/basicsr/default.nix
new file mode 100644
index 000000000000..e838f8553080
--- /dev/null
+++ b/pkgs/development/python-modules/basicsr/default.nix
@@ -0,0 +1,86 @@
+/**
+  ## Known error states
+
+  - `pkgs.python313Packages` -> "error: future-1.0.0 not supported for interpreter python3.13"
+*/
+{
+  addict,
+  buildPythonPackage,
+  config,
+  cython,
+  fetchFromGitHub,
+  future,
+  lib,
+  lmdb,
+  numpy,
+  opencv-python,
+  opencv-python-withCuda,
+  pillow,
+  pyyaml,
+  requests,
+  scikit-image,
+  scipy,
+  setuptools,
+  tensorboard,
+  torch,
+  torchWithCuda,
+  torchvision,
+  torchvisionWithCuda,
+  tqdm,
+  yapf,
+}:
+
+buildPythonPackage (finalAttrs: {
+  version = "1.4.2";
+  pname = "BasicSR";
+
+  doCheck = false;
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    addict
+    cython
+    future
+    lmdb
+    numpy
+    pillow
+    pyyaml
+    requests
+    scikit-image
+    scipy
+    tensorboard
+    tqdm
+    yapf
+  ]
+  ++ lib.lists.optionals (!config.cudaSupport) [
+    opencv-python
+    torch
+    torchvision
+  ]
+  ++ lib.lists.optionals config.cudaSupport [
+    opencv-python-withCuda
+    torchWithCuda
+    torchvisionWithCuda
+  ];
+
+  preBuild = ''
+    sed -i 's/tb-nightly/tensorboard/' requirements.txt;
+  '';
+
+  src = fetchFromGitHub {
+    owner = "xinntao";
+    repo = "BasicSR";
+    rev = "651835a1b9d38dbbdaf45750f56906be2364f01a";
+    hash = "sha256-UfwwwF0h0c5oPeGhj0w5Zw2edjPNoQWNG4pKHBwMU2I=";
+  };
+
+  meta = {
+    description = "Open Source Image and Video Restoration Toolbox for Super-resolution, Denoise, Deblurring, etc. Currently, it includes EDSR, RCAN, SRResNet, SRGAN, ESRGAN, EDVR, BasicVSR, SwinIR, ECBSR, etc. Also support StyleGAN2, DFDNet.";
+    homepage = "https://basicsr.readthedocs.io/en/latest/";
+    changelog = "https://github.com/XPixelGroup/BasicSR/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ S0AndS0 ];
+  };
+})
diff --git a/pkgs/development/python-modules/comtypes/default.nix b/pkgs/development/python-modules/comtypes/default.nix
new file mode 100644
index 000000000000..d59a72b265ca
--- /dev/null
+++ b/pkgs/development/python-modules/comtypes/default.nix
@@ -0,0 +1,44 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  mypy,
+  numpy,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comtypes";
+  version = "1.1.7";
+
+  src = fetchFromGitHub {
+    owner = "enthought";
+    repo = "comtypes";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-1d5JIN+ScWL0VWQBkZvpXN3m7rYWLeznlg4W7YUhJjE=";
+  };
+
+  doCheck = false;
+  pyproject = true;
+
+  build-system = [
+    wheel
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    mypy
+  ];
+
+  meta = {
+    changelog = "https://github.com/enthought/comtypes/releases/tag/${finalAttrs.version}";
+    description = "A pure Python, lightweight COM client and server framework, based on the ctypes Python FFI package.";
+    homepage = "https://github.com/enthought/comtypes/tree/${finalAttrs.version}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [
+      S0AndS0
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/facexlib/default.nix b/pkgs/development/python-modules/facexlib/default.nix
new file mode 100644
index 000000000000..cb455e39072c
--- /dev/null
+++ b/pkgs/development/python-modules/facexlib/default.nix
@@ -0,0 +1,67 @@
+{
+  buildPythonPackage,
+  config,
+  cython,
+  fetchFromGitHub,
+  filterpy,
+  lib,
+  numba,
+  numpy,
+  opencv-python,
+  opencv-python-withCuda,
+  pillow,
+  scipy,
+  setuptools,
+  torch,
+  torchWithCuda,
+  torchvision,
+  torchvisionWithCuda,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  version = "0.2.5";
+  pname = "facexlib";
+
+  dependencies = [
+    cython
+    filterpy
+    numba
+    numpy
+    pillow
+    scipy
+    tqdm
+  ]
+  ++ lib.lists.optionals (!config.cudaSupport) [
+    opencv-python
+    torch
+    torchvision
+  ]
+  ++ lib.lists.optionals config.cudaSupport [
+    opencv-python-withCuda
+    torchWithCuda
+    torchvisionWithCuda
+  ];
+
+  doCheck = false;
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "xinntao";
+    repo = "facexlib";
+    rev = "9557a45094f3e4619fc5c145ef76adf9710fd054";
+    hash = "sha256-2mqjGtrOigOxyGFEFZBK2/SqEhIv5cbrQU/bYDVje7Q=";
+  };
+
+  meta = {
+    description = "FaceXlib aims at providing ready-to-use face-related functions based on current STOA open-source methods.";
+    homepage = "https://github.com/xinntao/facexlib";
+    changelog = "https://github.com/xinntao/facexlib/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      S0AndS0
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/gfpgan/default.nix b/pkgs/development/python-modules/gfpgan/default.nix
new file mode 100644
index 000000000000..4598349dbf48
--- /dev/null
+++ b/pkgs/development/python-modules/gfpgan/default.nix
@@ -0,0 +1,77 @@
+{
+  basicsr,
+  buildPythonPackage,
+  config,
+  cython,
+  facexlib,
+  fetchFromGitHub,
+  lib,
+  lmdb,
+  numpy,
+  opencv-python,
+  opencv-python-withCuda,
+  pyyaml,
+  scipy,
+  setuptools,
+  tensorboard,
+  torch,
+  torchWithCuda,
+  torchvision,
+  torchvisionWithCuda,
+  tqdm,
+  yapf,
+}:
+
+buildPythonPackage (finalAttrs: {
+  version = "1.3.8";
+  pname = "GFPGAN";
+
+  dependencies = [
+    basicsr
+    cython
+    facexlib
+    lmdb
+    numpy
+    pyyaml
+    scipy
+    tensorboard
+    tqdm
+    yapf
+  ]
+  ++ lib.lists.optionals (!config.cudaSupport) [
+    opencv-python
+    torch
+    torchvision
+  ]
+  ++ lib.lists.optionals config.cudaSupport [
+    opencv-python-withCuda
+    torchWithCuda
+    torchvisionWithCuda
+  ];
+
+  preBuild = ''
+    sed -i 's/tb-nightly/tensorboard/' requirements.txt;
+  '';
+
+  doCheck = false;
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "TencentARC";
+    repo = "GFPGAN";
+    rev = "2eac2033893ca7f427f4035d80fe95b92649ac56";
+    hash = "sha256-frJ3hSniHvCSEPB1awJsXLuUxYRRMbV9GS4GSPKwXOg=";
+  };
+
+  meta = {
+    description = "GFPGAN aims at developing Practical Algorithms for Real-world Face Restoration.";
+    homepage = "https://github.com/TencentARC/GFPGAN";
+    changelog = "https://github.com/TencentARC/GFPGAN/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      S0AndS0
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/opennsfw2/default.nix b/pkgs/development/python-modules/opennsfw2/default.nix
new file mode 100644
index 000000000000..1aaf7c611389
--- /dev/null
+++ b/pkgs/development/python-modules/opennsfw2/default.nix
@@ -0,0 +1,69 @@
+{
+  buildPythonPackage,
+  config,
+  fetchPypi,
+  ffmpeg,
+  gdown,
+  keras,
+  kerasWithCuda,
+  lib,
+  matplotlib,
+  numpy,
+  opencv-python,
+  opencv-python-withCuda,
+  pillow,
+  scikit-image,
+  setuptools,
+  tensorflow,
+  tensorflowWithCuda,
+  tqdm,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "opennsfw2";
+  version = "0.10.2";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-xs6gcy3A8Y52YWXAg0JXechMpqAfEWm/pdDUqgUxHk8=";
+  };
+
+  doCheck = false;
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    ffmpeg
+    gdown
+    matplotlib
+    numpy
+    pillow
+    scikit-image
+    tqdm
+  ]
+  ++ lib.lists.optionals (!config.cudaSupport) [
+    keras
+    opencv-python
+    tensorflow
+  ]
+  ++ lib.lists.optionals config.cudaSupport [
+    kerasWithCuda
+    opencv-python-withCuda
+    tensorflowWithCuda
+  ];
+
+  meta = {
+    changelog = "https://github.com/bhky/opennsfw2/releases/tag/v${finalAttrs.version}";
+    description = "Keras implementation of the Yahoo Open-NSFW model";
+    homepage = "https://github.com/bhky/opennsfw2/tree/v${finalAttrs.version}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [
+      S0AndS0
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/pygrabber/default.nix b/pkgs/development/python-modules/pygrabber/default.nix
new file mode 100644
index 000000000000..2a907fd8f46f
--- /dev/null
+++ b/pkgs/development/python-modules/pygrabber/default.nix
@@ -0,0 +1,52 @@
+{
+  buildPythonPackage,
+  comtypes,
+  config,
+  fetchPypi,
+  lib,
+  numpy,
+  opencv-python,
+  opencv-python-withCuda,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pygrabber";
+  version = "0.2";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-5YSxGdTJuajzOes00f5/3RYhSiv1oYdhcRRcrr255BM=";
+  };
+
+  doCheck = false;
+  pyproject = true;
+
+  build-system = [
+    wheel
+    setuptools
+  ];
+
+  ## WARN: pygrabber==0.1 is in requirements.txt wat?!
+  dependencies = [
+    comtypes
+    numpy
+  ]
+  ++ lib.lists.optionals (!config.cudaSupport) [
+    opencv-python
+  ]
+  ++ lib.lists.optionals config.cudaSupport [
+    opencv-python-withCuda
+  ];
+
+  meta = {
+    changelog = "https://pypi.org/project/pygrabber/${finalAttrs.version}";
+    description = "Python library that enables you to use video cameras from Python on Windows";
+    homepage = "https://github.com/andreaschiavinato/python_grabber/";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [
+      S0AndS0
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7aedf94dae3..d4109026e028 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1834,6 +1834,12 @@ self: super: with self; {
 
   basiciw = callPackage ../development/python-modules/basiciw { };
 
+  basicsr =
+    if (pythonAtLeast "3.12" && !pythonOlder "3.12") then
+      null
+    else
+      callPackage ../development/python-modules/basicsr { };
+
   batchgenerators = callPackage ../development/python-modules/batchgenerators { };
 
   batchspawner = callPackage ../development/python-modules/batchspawner { };
@@ -3078,6 +3084,8 @@ self: super: with self; {
 
   compressed-tensors = callPackage ../development/python-modules/compressed-tensors { };
 
+  comtypes = callPackage ../development/python-modules/comtypes { };
+
   concord232 = callPackage ../development/python-modules/concord232 { };
 
   concurrent-log-handler = callPackage ../development/python-modules/concurrent-log-handler { };
@@ -5239,6 +5247,8 @@ self: super: with self; {
 
   facenet-pytorch = callPackage ../development/python-modules/facenet-pytorch { };
 
+  facexlib = callPackage ../development/python-modules/facexlib { };
+
   factory-boy = callPackage ../development/python-modules/factory-boy { };
 
   faicons = callPackage ../development/python-modules/faicons { };
@@ -6149,6 +6159,8 @@ self: super: with self; {
 
   gflanguages = callPackage ../development/python-modules/gflanguages { };
 
+  gfpgan = callPackage ../development/python-modules/gfpgan { };
+
   gfsubsets = callPackage ../development/python-modules/gfsubsets { };
 
   gftools = callPackage ../development/python-modules/gftools { };
@@ -8128,6 +8140,21 @@ self: super: with self; {
 
   keras = callPackage ../development/python-modules/keras { };
 
+  kerasWithCuda = keras.override {
+    tensorflow = tensorflowWithCuda;
+    torch = torchWithCuda;
+    tf-keras = (
+      tf-keras.override {
+        tensorflow = tensorflowWithCuda;
+      }
+    );
+    tf2onnx = (
+      tf2onnx.override {
+        tensorflow = tensorflowWithCuda;
+      }
+    );
+  };
+
   kerbad = callPackage ../development/python-modules/kerbad { };
 
   kerberos = callPackage ../development/python-modules/kerberos { };
@@ -11385,6 +11412,16 @@ self: super: with self; {
 
   opencv-python-headless = callPackage ../development/python-modules/opencv-python-headless { };
 
+  opencv-python-withCuda = mkPythonMetaPackage {
+    pname = "opencv-python";
+    inherit (opencv4Full) version;
+    dependencies = [ opencv4Full ];
+    optional-dependencies = opencv4Full.optional-dependencies or { };
+    meta = {
+      inherit (opencv4Full.meta) description homepage;
+    };
+  };
+
   opencv4 = toPythonModule (
     pkgs.opencv4.override {
       enablePython = true;
@@ -19272,6 +19309,10 @@ self: super: with self; {
 
   torchvision-bin = callPackage ../development/python-modules/torchvision/bin.nix { };
 
+  torchvisionWithCuda = callPackage ../development/python-modules/torchvision {
+    torch = torchWithCuda;
+  };
+
   torf = callPackage ../development/python-modules/torf { };
 
   tornado = callPackage ../development/python-modules/tornado { };

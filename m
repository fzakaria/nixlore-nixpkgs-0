From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/39] comfyui: init at 0.3.59
Date: Wed, 10 Sep 2025 17:58:13 +0000
Message-ID: <441841.patch.d720e2bcdb96@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/d720e2bcdb96a903faff538c0c7a22846b7fa782
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../make-custom_nodes-if-not-exists.patch     |  19 ++++
 pkgs/by-name/co/comfyui/package.nix           | 106 ++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/co/comfyui/make-custom_nodes-if-not-exists.patch
 create mode 100644 pkgs/by-name/co/comfyui/package.nix

diff --git a/pkgs/by-name/co/comfyui/make-custom_nodes-if-not-exists.patch b/pkgs/by-name/co/comfyui/make-custom_nodes-if-not-exists.patch
new file mode 100644
index 000000000000..aa59f7d98e0e
--- /dev/null
+++ b/pkgs/by-name/co/comfyui/make-custom_nodes-if-not-exists.patch
@@ -0,0 +1,19 @@
+diff --git a/folder_paths.py b/folder_paths.py
+index f110d832..46609b44 100644
+--- a/folder_paths.py
++++ b/folder_paths.py
+@@ -103,6 +103,14 @@ if not os.path.exists(input_directory):
+     except:
+         logging.error("Failed to create input directory")
+ 
++custom_nodes_paths, _ = folder_names_and_paths["custom_nodes"]
++for directory in custom_nodes_paths:
++    if not os.path.exists(directory):
++        try:
++            os.makedirs(directory)
++        except:
++            logging.error(f"Failed to create custom_nodes directory: {directory}")
++
+ def set_output_directory(output_dir: str) -> None:
+     global output_directory
+     output_directory = output_dir
diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
new file mode 100644
index 000000000000..9ec3bbf9be99
--- /dev/null
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "comfyui";
+  version = "0.3.59";
+  # wrapping the source since it's designed to be ran by hand
+  # as `python ./main.py`
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "comfyanonymous";
+    repo = "ComfyUI";
+    rev = "v${version}";
+    hash = "sha256-ySh1nDMYPtV3OclODEPlq09VXEVO4DxDhRpKg6OMkkY=";
+  };
+
+  patches = [
+    # makes usage of `comfyui` cli with altered base-dir mostly painless
+    # https://github.com/comfyanonymous/ComfyUI/pull/9803
+    ./make-custom_nodes-if-not-exists.patch
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  dependencies = with python3Packages; [
+    aiohttp
+    alembic
+    av
+    comfyui-embedded-docs
+    comfyui-frontend-package
+    comfyui-workflow-templates
+    einops
+    kornia
+    numpy
+    pillow
+    psutil
+    pydantic
+    pydantic-settings
+    pyyaml
+    safetensors
+    scipy
+    sentencepiece
+    soundfile
+    spandrel
+    sqlalchemy
+    tokenizers
+    torch
+    torchaudio
+    torchsde
+    torchvision
+    tqdm
+    transformers
+    yarl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,opt/comfyui}
+    # Copy the app files
+    cp -r ./ $out/opt/comfyui/
+
+    runHook postInstall
+  '';
+
+  # create our executable `comfyui`
+  # since the nix store is read-only we provide a sensible default alternative
+  # for --base-dir and --database-url, putting contents within $XDG_DATA_HOME/comfyui
+  # if the same flags are defined later those values will take precedence
+  #
+  # users will still need to specify different launch options if
+  # "Torch not compiled with CUDA enabled"
+  # --cpu should always work but would be undesirable as a default
+  postFixup = ''
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/comfyui \
+      --add-flags "$out/opt/comfyui/main.py" \
+      --add-flags '--base-dir "''${XDG_DATA_HOME:-$HOME/.local/share}/comfyui"' \
+      --add-flags '--database-url "sqlite:////''${XDG_DATA_HOME:-$HOME/.local/share}/comfyui/user/comfyui.db"' \
+      --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out"/bin/comfyui --help
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "The most powerful and modular diffusion model GUI, api and backend with a graph/nodes interface";
+    homepage = "https://github.com/comfyanonymous/ComfyUI";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+    mainProgram = "comfyui";
+  };
+}

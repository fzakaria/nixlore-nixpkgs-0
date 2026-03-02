From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Mon, 02 Mar 2026 00:05:13 +0000
Message-ID: <487987.rc2870029581@nixpkgs.nixlore.dev>
In-Reply-To: <487987.patch.91efa84c24b0@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev> <487987.patch.91efa84c24b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#discussion_r2870029581
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
> @@ -8,12 +8,13 @@ index e9b36e2a2..bc9e2f1e3 100644
>   
>  +import os
>  +import json
> ++import shlex

You cannot just add lines to a patch without updating the line markers (L5).

I recreated the patch, feel free to copy/paste it.

```patch
diff --git a/setup.py b/setup.py
index 7caaa6846..2359c1974 100644
--- a/setup.py
+++ b/setup.py
@@ -23,6 +23,15 @@ from setuptools.command.develop import develop
 from setuptools_scm import get_version
 from torch.utils.cpp_extension import CUDA_HOME, ROCM_HOME
 
+import os
+import json
+import shlex
+
+if "NIX_ATTRS_JSON_FILE" in os.environ:
+    with open(os.environ["NIX_ATTRS_JSON_FILE"], "r") as f:
+        NIX_ATTRS = json.load(f)
+else:
+    NIX_ATTRS = { "cmakeFlags": shlex.split(os.environ.get("cmakeFlags", "")) }
 
 def load_module_from_path(module_name, path):
     spec = importlib.util.spec_from_file_location(module_name, path)
@@ -227,6 +236,7 @@ class cmake_build_ext(build_ext):
         cmake_args = [
             "-DCMAKE_BUILD_TYPE={}".format(cfg),
             "-DVLLM_TARGET_DEVICE={}".format(VLLM_TARGET_DEVICE),
+            *NIX_ATTRS["cmakeFlags"],
         ]
 
         verbose = envs.VERBOSE
```

From: "Marven11" <Marven11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Fri, 10 Oct 2025 03:27:01 +0000
Message-ID: <450190.c3388156604@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3388156604
X-GitHub-Login: Marven11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I ran into another problem: `vllm` cannot detect the CUDA environment because it uses the bundled `nvidia-ml-py`, which cannot detect the CUTLASS library correctly on my machine.

Also, the `.nix` file [provides the wrong third-party dependency](https://github.com/NixOS/nixpkgs/blob/c9b6fb798541223bbb396d287d16f43520250518/pkgs/development/python-modules/vllm/default.nix#L38) called `pynvml`.

I replaced the exact import line and fixed the dependency provided by the `.nix` file to make `vllm` use the `nvidia-ml-py` package correctly.

```patch
diff --git a/vllm/0006-avoid-bundle-nvidia-ml-py.patch b/vllm/0006-avoid-bundle-nvidia-ml-py.patch
new file mode 100644
index 0000000..f7c8406
--- /dev/null
+++ b/vllm/0006-avoid-bundle-nvidia-ml-py.patch
@@ -0,0 +1,40 @@
+diff --git a/vllm/utils/__init__.py b/vllm/utils/__init__.py
+index 11d668600..6f98e0c04 100644
+--- a/vllm/utils/__init__.py
++++ b/vllm/utils/__init__.py
+@@ -3123,33 +3123,8 @@ def run_method(obj: Any, method: Union[str, bytes, Callable], args: tuple[Any],
+
+
+ def import_pynvml():
+-    """
+-    Historical comments:
+-
+-    libnvml.so is the library behind nvidia-smi, and
+-    pynvml is a Python wrapper around it. We use it to get GPU
+-    status without initializing CUDA context in the current process.
+-    Historically, there are two packages that provide pynvml:
+-    - `nvidia-ml-py` (https://pypi.org/project/nvidia-ml-py/): The official
+-        wrapper. It is a dependency of vLLM, and is installed when users
+-        install vLLM. It provides a Python module named `pynvml`.
+-    - `pynvml` (https://pypi.org/project/pynvml/): An unofficial wrapper.
+-        Prior to version 12.0, it also provides a Python module `pynvml`,
+-        and therefore conflicts with the official one. What's worse,
+-        the module is a Python package, and has higher priority than
+-        the official one which is a standalone Python file.
+-        This causes errors when both of them are installed.
+-        Starting from version 12.0, it migrates to a new module
+-        named `pynvml_utils` to avoid the conflict.
+-    It is so confusing that many packages in the community use the
+-    unofficial one by mistake, and we have to handle this case.
+-    For example, `nvcr.io/nvidia/pytorch:24.12-py3` uses the unofficial
+-    one, and it will cause errors, see the issue
+-    https://github.com/vllm-project/vllm/issues/12847 for example.
+-    After all the troubles, we decide to copy the official `pynvml`
+-    module to our codebase, and use it directly.
+-    """
+-    import vllm.third_party.pynvml as pynvml
++    # We provide nvidia-ml-py as is in NixOS.
++    import pynvml
+     return pynvml
+
+
diff --git a/vllm/vllm.nix b/vllm/vllm.nix
index 5056e6e..38c0e8f 100644
--- a/vllm/vllm.nix
+++ b/vllm/vllm.nix
@@ -35,7 +35,7 @@
   uvicorn,
   pydantic,
   aioprometheus,
-  pynvml,
+  nvidia-ml-py,
   openai,
   pyzmq,
   tiktoken,
@@ -293,6 +293,7 @@ buildPythonPackage rec {
     ./0002-setup.py-nix-support-respect-cmakeFlags.patch
     ./0003-propagate-pythonpath.patch
     ./0005-drop-intel-reqs.patch
+    ./0006-avoid-bundle-nvidia-ml-py.patch
   ];

   postPatch = ''
@@ -424,7 +425,7 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals cudaSupport [
     cupy
-    pynvml
+    nvidia-ml-py
     flashinfer
   ];

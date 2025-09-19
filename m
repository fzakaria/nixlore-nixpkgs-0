From: "poly2it" <poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Fri, 19 Sep 2025 13:17:19 +0000
Message-ID: <429117.c3312166615@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3312166615
X-GitHub-Login: poly2it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On latest master, I still can't build vllm due to a build failure with `python3.12-xformers-0.0.32.post2`.
```
error: builder for '/nix/store/c5dng81kd91rcfl1brav3w9kfdjq1pwn-python3.12-xformers-0.0.32.post2.drv' f
ailed with exit code 1;
       last 25 log lines:
       >   File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.1
2/site-packages/setuptools/command/build_ext.py", line 96, in run
       >     _build_ext.run(self)
       >   File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.1
2/site-packages/setuptools/_distutils/command/build_ext.py", line 368, in run
       >     self.build_extensions()
       >   File "<string>", line 679, in build_extensions
       >   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site
-packages/torch/utils/cpp_extension.py", line 1072, in build_extensions
       >     build_ext.build_extensions(self)
       >   File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.1
2/site-packages/setuptools/_distutils/command/build_ext.py", line 484, in build_extensions
       >     self._build_extensions_serial()
       >   File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.1
2/site-packages/setuptools/_distutils/command/build_ext.py", line 510, in _build_extensions_serial
       >     self.build_extension(ext)
       >   File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.1
2/site-packages/setuptools/command/build_ext.py", line 261, in build_extension
       >     _build_ext.build_extension(self, ext)
       >   File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.1
2/site-packages/setuptools/_distutils/command/build_ext.py", line 565, in build_extension
       >     objects = self.compiler.compile(
       >               ^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site
-packages/torch/utils/cpp_extension.py", line 856, in unix_wrap_ninja_compile
       >     _write_ninja_file_and_compile_objects(
       >   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site
-packages/torch/utils/cpp_extension.py", line 2227, in _write_ninja_file_and_compile_objects
       >     _run_ninja_build(
       >   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site
-packages/torch/utils/cpp_extension.py", line 2612, in _run_ninja_build
       >     raise RuntimeError(message) from e
       > RuntimeError: Error compiling objects for extension
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/c5dng81kd91rcfl1brav3w9kfdjq1pwn-python3.12-xformers-0.0.32.post2.drv
error: 1 dependencies of derivation '/nix/store/jpfrfhw242law9b811c9pryqcpks9bx4-python3.12-vllm-0.10.1
.1.drv' failed to build
┏━ Dependency Graph:
┃ ┌─ ✔ python3.12-depyf-0.19.0 ⏱ 1m52s
┃ ├─ ✔ python3.12-xgrammar-0.1.24 ⏱ 2m49s
┃ ├─ ✔ python3.12-llguidance-1.2.0 ⏱ 2m50s
┃ ├─ ✔ python3.12-compressed-tensors-0.11.0 ⏱ 2m50s
┃ ├─ ✔ python3.12-torchvision-0.23.0 ⏱ 4m42s
┃ │     ┌─ ✔ python3.12-transformers-4.56.1 ⏱ 1m20s
┃ │  ┌─ ✔ python3.12-outlines-core-0.2.11 ⏱ 2m50s
┃ ├─ ✔ python3.12-outlines-1.2.3 ⏱ 27s
┃ ├─ ✔ python3.12-torchaudio-2.8.0 ⏱ 5m10s
┃ ├─ ⏵ python3.12-bitsandbytes-0.47.0 ⏱ 5m10s
┃ ├─ ⚠ python3.12-xformers-0.0.32.post2 failed with exit code 1 after ⏱ 5m10s
┃ ⏸ python3.12-vllm-0.10.1.1
┣━━━ Builds            │ Downloads         │ Host
┃    ⏵ 1 │ ✔ 106 │     │     │       │     │ localhost
┃        │       │     │     │ ↓ 653 │     │ https://cache.nixos.org
┗━ ∑ ⏵ 1 │ ✔ 106 │ ⏸ 1 │ ↓ 0 │ ↓ 653 │ ⏸ 0 │ ⚠ Exited after 1 build failures at 13:08:59 after 1h47m13s
```

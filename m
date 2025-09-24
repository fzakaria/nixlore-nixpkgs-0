From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Wed, 24 Sep 2025 15:38:32 +0000
Message-ID: <441728.c3329517118@nixpkgs.nixlore.dev>
In-Reply-To: <441728@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#issuecomment-3329517118
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run it on a CUDA NixOS system and got this:
```
gaetan in 🌐 cuda in nixpkgs on  unsloth-add-cuda-tests took 23s 
❯ ./result/bin/tester-cuda 
Traceback (most recent call last):
  File "/home/gaetan/nix/nixpkgs/./result/bin/tester-cuda", line 10, in <module>
    runpy.run_path(
  File "<frozen runpy>", line 287, in run_path
  File "<frozen runpy>", line 98, in _run_module_code
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/il742kj2gwi97i5k9pci89q8yjx08vgi-source/tests/qlora/test_unsloth_qlora_train_and_merge.py", line 23, in <module>
    from unsloth import FastLanguageModel
  File "/nix/store/nijs3iv213kq86imkw0gbx6ns47c1ax0-python3-3.12.11-env/lib/python3.12/site-packages/unsloth/__init__.py", line 79, in <module>
    DEVICE_TYPE : str = get_device_type()
                        ^^^^^^^^^^^^^^^^^
  File "/nix/store/nijs3iv213kq86imkw0gbx6ns47c1ax0-python3-3.12.11-env/lib/python3.12/site-packages/unsloth/__init__.py", line 77, in get_device_type
    raise NotImplementedError("Unsloth currently only works on NVIDIA GPUs and Intel GPUs.")
NotImplementedError: Unsloth currently only works on NVIDIA GPUs and Intel GPUs.
```

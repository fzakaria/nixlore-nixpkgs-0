From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 29 Sep 2025 08:50:29 +0000
Message-ID: <441728.c3345760161@nixpkgs.nixlore.dev>
In-Reply-To: <441728@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#issuecomment-3345760161
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `python3Packages.unsloth.tests.qlora-train-and-merge` and then running the test as a script works fine.
However, trying to run the test in the nix sandbox (`python3Packages.unsloth.tests.qlora-train-and-merge.gpuCheck`) fails with:
```
🦥 Unsloth: Will patch your computer to enable 2x faster free finetuning.
🦥 Unsloth Zoo will now patch everything to make training faster!
Traceback (most recent call last):
  File "/nix/store/3pcgn0jy2mz8w8i1jh25n6mhzwnji072-tester-cuda/bin/tester-cuda", line 10, in <module>
    runpy.run_path(
  File "<frozen runpy>", line 287, in run_path
  File "<frozen runpy>", line 98, in _run_module_code
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/il742kj2gwi97i5k9pci89q8yjx08vgi-source/tests/qlora/test_unsloth_qlora_train_and_merge.py", line 102, in <module>
    model, tokenizer = get_unsloth_model_and_tokenizer(
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/il742kj2gwi97i5k9pci89q8yjx08vgi-source/tests/qlora/test_unsloth_qlora_train_and_merge.py", line 52, in get_unsloth_model_and_tokenizer
    return FastLanguageModel.from_pretrained(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/n7x411gmqngxi64lq9ps3x30a8zrash3-python3-3.12.11-env/lib/python3.12/site-packages/unsloth/models/loader.py", line 206, in from_pretrained
    model_types = get_transformers_model_type(model_config or peft_config)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/n7x411gmqngxi64lq9ps3x30a8zrash3-python3-3.12.11-env/lib/python3.12/site-packages/unsloth_zoo/compiler.py", line 221, in get_transformers_model_type
    raise TypeError(f"Unsloth: Cannot determine model type for config file: {str(config)}")
TypeError: Unsloth: Cannot determine model type for config file: None
```

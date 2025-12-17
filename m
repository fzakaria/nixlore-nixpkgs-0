From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trl: 0.25.1 -> 0.26.1
Date: Wed, 17 Dec 2025 20:46:04 +0000
Message-ID: <470654.c3667090446@nixpkgs.nixlore.dev>
In-Reply-To: <470654@nixpkgs.nixlore.dev>
References: <470654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470654#issuecomment-3667090446
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When attempting to run the Unsloth GPU tests from https://github.com/NixOS/nixpkgs/pull/441728 with this version of `trl`, if fails with the error below.

Since `unsloth` and `unsloth-zoo` are the only packages depending on this library and do not support the new version, I am closing this update request for now.
```
./result/bin/tester-cuda
🦥 Unsloth: Will patch your computer to enable 2x faster free finetuning.
🦥 Unsloth Zoo will now patch everything to make training faster!
Traceback (most recent call last):
  File "/home/sepal/Repos/hoh/nixpkgs/./result/bin/tester-cuda", line 10, in <module>
    runpy.run_path(
    ~~~~~~~~~~~~~~^
        "/nix/store/il742kj2gwi97i5k9pci89q8yjx08vgi-source/tests/qlora/test_unsloth_qlora_train_and_merge.py",
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        run_name="__main__"
        ^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "<frozen runpy>", line 287, in run_path
  File "<frozen runpy>", line 98, in _run_module_code
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/il742kj2gwi97i5k9pci89q8yjx08vgi-source/tests/qlora/test_unsloth_qlora_train_and_merge.py", line 23, in <module>
    from unsloth import FastLanguageModel
  File "/nix/store/bpvjqiv77bnrnscxm3qi8azj4j94dkm8-python3-3.13.9-env/lib/python3.13/site-packages/unsloth/__init__.py", line 264, in <module>
    from .models import *
  File "/nix/store/bpvjqiv77bnrnscxm3qi8azj4j94dkm8-python3-3.13.9-env/lib/python3.13/site-packages/unsloth/models/__init__.py", line 15, in <module>
    from .llama import FastLlamaModel
  File "/nix/store/bpvjqiv77bnrnscxm3qi8azj4j94dkm8-python3-3.13.9-env/lib/python3.13/site-packages/unsloth/models/llama.py", line 3400, in <module>
    PatchFastRL(FastLanguageModel = FastLlamaModel)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bpvjqiv77bnrnscxm3qi8azj4j94dkm8-python3-3.13.9-env/lib/python3.13/site-packages/unsloth/models/rl.py", line 1348, in PatchFastRL
    patch_trl_openenv()
    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/bpvjqiv77bnrnscxm3qi8azj4j94dkm8-python3-3.13.9-env/lib/python3.13/site-packages/unsloth/models/rl.py", line 1340, in patch_trl_openenv
    function()  # Call the function to apply the patch
    ~~~~~~~~^^
  File "/nix/store/bpvjqiv77bnrnscxm3qi8azj4j94dkm8-python3-3.13.9-env/lib/python3.13/site-packages/unsloth/models/rl_replacements.py", line 953, in openenv_vllm_reload_weights
    import trl.experimental.openenv.utils as openenv_utils
  File "/nix/store/bpvjqiv77bnrnscxm3qi8azj4j94dkm8-python3-3.13.9-env/lib/python3.13/site-packages/trl/experimental/openenv/__init__.py", line 15, in <module>
    from .utils import generate_rollout_completions
  File "/nix/store/bpvjqiv77bnrnscxm3qi8azj4j94dkm8-python3-3.13.9-env/lib/python3.13/site-packages/trl/experimental/openenv/utils.py", line 34, in <module>
    ) -> SamplingParams:
         ^^^^^^^^^^^^^^
NameError: name 'SamplingParams' is not defined
```

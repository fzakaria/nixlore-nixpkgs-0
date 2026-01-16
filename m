From: "luqasn" <luqasn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tts: broken due to breaking change in transformers dependency
Date: Fri, 16 Jan 2026 22:25:45 +0000
Message-ID: <480827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480827
X-GitHub-Login: luqasn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

A python dependency, `transformers`, had a breaking change, (re)moving an export.

see also https://github.com/coqui-ai/TTS/issues/4388

### Steps to reproduce

Run it, e.g. `tts --text "test" --pipe_out`

### Expected behaviour

It works

### Screenshots

_No response_

### Relevant log output
```console
2026-01-16 23:10:26.070936: I tensorflow/core/util/port.cc:153] oneDNN custom operations are on. You may see slightly different numerical results due to floating-point round-off errors from different computation orders. To turn them off, set the environment variable `TF_ENABLE_ONEDNN_OPTS=0`.
2026-01-16 23:10:26.100041: I tensorflow/core/platform/cpu_feature_guard.cc:210] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
To enable the following instructions: AVX2 AVX512F AVX512_VNNI AVX512_BF16 FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
2026-01-16 23:10:28.954878: I tensorflow/core/util/port.cc:153] oneDNN custom operations are on. You may see slightly different numerical results due to floating-point round-off errors from different computation orders. To turn them off, set the environment variable `TF_ENABLE_ONEDNN_OPTS=0`.
Traceback (most recent call last):
  File "/nix/store/2f931pgvqhqv878qz6km32mdhkif3ijg-coqui-tts-0.26.2/bin/.tts-wrapped", line 6, in <module>
    from TTS.bin.synthesize import main
  File "/nix/store/2f931pgvqhqv878qz6km32mdhkif3ijg-coqui-tts-0.26.2/lib/python3.13/site-packages/TTS/__init__.py", line 25, in <module>
    from TTS.tts.configs.xtts_config import XttsConfig
  File "/nix/store/2f931pgvqhqv878qz6km32mdhkif3ijg-coqui-tts-0.26.2/lib/python3.13/site-packages/TTS/tts/configs/xtts_config.py", line 4, in <module>
    from TTS.tts.models.xtts import XttsArgs, XttsAudioConfig
  File "/nix/store/2f931pgvqhqv878qz6km32mdhkif3ijg-coqui-tts-0.26.2/lib/python3.13/site-packages/TTS/tts/models/xtts.py", line 13, in <module>
    from TTS.tts.layers.xtts.gpt import GPT
  File "/nix/store/2f931pgvqhqv878qz6km32mdhkif3ijg-coqui-tts-0.26.2/lib/python3.13/site-packages/TTS/tts/layers/xtts/gpt.py", line 16, in <module>
    from TTS.tts.layers.xtts.gpt_inference import GPT2InferenceModel
  File "/nix/store/2f931pgvqhqv878qz6km32mdhkif3ijg-coqui-tts-0.26.2/lib/python3.13/site-packages/TTS/tts/layers/xtts/gpt_inference.py", line 6, in <module>
    from TTS.tts.layers.xtts.stream_generator import StreamGenerationConfig
  File "/nix/store/2f931pgvqhqv878qz6km32mdhkif3ijg-coqui-tts-0.26.2/lib/python3.13/site-packages/TTS/tts/layers/xtts/stream_generator.py", line 13, in <module>
    from transformers import (
    ...<12 lines>...
    )
ImportError: cannot import name 'BeamSearchScorer' from 'transformers' (/nix/store/v4ksb2rarkg5wvkcf65ylabnmz2hlp2y-python3.13-transformers-4.57.3/lib/python3.13/site-packages/transformers/__init__.py)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480827

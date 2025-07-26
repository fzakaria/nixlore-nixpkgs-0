From: "danhab99" <danhab99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: whisperx: ctranslate2 is not compiled with cuda support
Date: Sat, 26 Jul 2025 03:21:55 +0000
Message-ID: <428499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428499
X-GitHub-Login: danhab99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

WhisperX won't use my graphics card because ctranslate2 is not compiled with cuda support, not sure what it will take to change that for me at time time so I'd really appreciate it if I can get some support. Thanks!

### Steps to reproduce

1. Add `whisperx` to environment.systemPakcages
2. Run `whisperx --device cuda --model small {some valid video file}`
3. Observe error `ValueError: This CTranslate2 package was not compiled with CUDA support`

### Expected behaviour

WhisperX transcribes a video using my graphics card

### Screenshots

_No response_

### Relevant log output
```console
whisperx --model_dir /bucket/whisperx --device cuda --model small --output_format srt Videos/2023-05-05_14-09-07.mp4
Traceback (most recent call last):
  File "/nix/store/8c730fmarj7gfk0z4cdkwdwn9sz67qbk-python3.12-whisperx-3.3.2/bin/.whisperx-wrapped", line 9, in <module>
    sys.exit(cli())
             ^^^^^
  File "/nix/store/8c730fmarj7gfk0z4cdkwdwn9sz67qbk-python3.12-whisperx-3.3.2/lib/python3.12/site-packages/whisperx/transcribe.py", line 178, in cli
    model = load_model(model_name, device=device, device_index=device_index, download_root=model_dir, compute_type=compute_type, language=args['language'], asr_options=asr_options, vad_options={"vad_onset": vad_onset, "vad_offset": vad_offset}, task=task, threads=faster_whisper_threads)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8c730fmarj7gfk0z4cdkwdwn9sz67qbk-python3.12-whisperx-3.3.2/lib/python3.12/site-packages/whisperx/asr.py", line 325, in load_model
    model = model or WhisperModel(whisper_arch,
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fa5s8h53gzy1gwk10l293jq1mkbqj1m4-python3.12-faster-whisper-1.1.1/lib/python3.12/site-packages/faster_whisper/transcribe.py", line 647, in __init__
    self.model = ctranslate2.models.Whisper(
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^
ValueError: This CTranslate2 package was not compiled with CUDA support
```
### Additional context

[Link to my dotfiles](https://github.com/danhab99/dotfiles/tree/1a0fc0b88a8104d5796bce19470f248927a24aa2)
```
OS: NixOS 25.11.20250605.d3d2d80 (Xantusia) x86_64 
Host: Micro-Star International Co., Ltd. Z590-A PRO (MS-7D09) 
Kernel: 6.12.32 
Uptime: 4 days, 2 hours, 44 mins 
Packages: 2270 (nix-system), 863 (nix-user), 6 (flatpak) 
Shell: bash 5.2.37 
Resolution: 1920x1080, 1920x1080, 1920x1080 
Terminal: /dev/pts/4 
CPU: Intel i9-10850K (20) @ 5.200GHz 
GPU: NVIDIA GeForce RTX 3060 Lite Hash Rate
Memory: 12507MiB / 64198MiB 
```
### System metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250605.d3d2d80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-23.05.tar.gz, nixos, nixpkgs"`
 - nixpkgs: `/nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source`
```
### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428499

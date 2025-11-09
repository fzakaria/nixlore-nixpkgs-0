From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: whisperx: crashes - missing omegaconf module
Date: Sun, 09 Nov 2025 22:05:46 +0000
Message-ID: <460172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460172
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when using whisperx it crash

### Steps to reproduce

just run `whisperx`

### Expected behaviour

not crash

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/pfxfhhv7mds36lxkvsj292hnfnp09bj6-python3.13-whisperx-3.7.4/bin/.whisperx-wrapped", line 9, in <module>
    sys.exit(cli())
             ~~~^^
  File "/nix/store/pfxfhhv7mds36lxkvsj292hnfnp09bj6-python3.13-whisperx-3.7.4/lib/python3.13/site-packages/whisperx/__main__.py", line 97, in cli
    transcribe_task(args, parser)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/pfxfhhv7mds36lxkvsj292hnfnp09bj6-python3.13-whisperx-3.7.4/lib/python3.13/site-packages/whisperx/transcribe.py", line 126, in transcribe_task
    model = load_model(
        model_name,
    ...<14 lines>...
        threads=faster_whisper_threads,
    )
  File "/nix/store/pfxfhhv7mds36lxkvsj292hnfnp09bj6-python3.13-whisperx-3.7.4/lib/python3.13/site-packages/whisperx/asr.py", line 412, in load_model
    vad_model = Pyannote(torch.device(device_vad), use_auth_token=None, **default_vad_options)
  File "/nix/store/pfxfhhv7mds36lxkvsj292hnfnp09bj6-python3.13-whisperx-3.7.4/lib/python3.13/site-packages/whisperx/vads/pyannote.py", line 240, in __init__
    self.vad_pipeline = load_vad_model(device, use_auth_token=use_auth_token, model_fp=model_fp)
                        ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pfxfhhv7mds36lxkvsj292hnfnp09bj6-python3.13-whisperx-3.7.4/lib/python3.13/site-packages/whisperx/vads/pyannote.py", line 43, in load_vad_model
    vad_model = Model.from_pretrained(model_fp, use_auth_token=use_auth_token)
  File "/nix/store/3mvck3mz8arghar9i87njmjan0dr81vw-python3.13-pyannote-audio-4.0.1/lib/python3.13/site-packages/pyannote/audio/core/model.py", line 602, in from_pretrained
    loaded_checkpoint = pl_load(path_to_model_checkpoint, map_location=map_location)
  File "/nix/store/5dzlp0vd06vg2pk1i9hmmldqkhqhnwk3-python3.13-lightning-2.5.5/lib/python3.13/site-packages/lightning/fabric/utilities/cloud_io.py", line 61, in _load
    return torch.load(
           ~~~~~~~~~~^
        f,
        ^^
        map_location=map_location,  # type: ignore[arg-type]
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        weights_only=weights_only,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/serialization.py", line 1530, in load
    return _load(
        opened_zipfile,
    ...<3 lines>...
        **pickle_load_args,
    )
  File "/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/serialization.py", line 2122, in _load
    result = unpickler.load()
  File "/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/serialization.py", line 2111, in find_class
    return super().find_class(mod_name, name)
           ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'omegaconf'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.6, NixOS, 25.11 (Xantusia), 25.11.20251108.b6a8526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/js3h59i67va69xbf90pdvcabd0ddqkcg-source`

### Notify maintainers

@bengsparks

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460172

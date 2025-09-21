From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: piper-tts: ImportError: cannot import name 'espeakbridge' from 'piper'
Date: Sun, 21 Sep 2025 15:49:37 +0000
Message-ID: <445002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445002
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

the current version of piper-tts crashes when attempting to use it at all.

### Steps to reproduce

1. Download a model and the associated json file (must be in same directory)
2. Attempt to generate output with piper, i;e `echo 'hi' |   piper --model /home/soup/.local/share/com.mikeasoft.pied/models/en_US-lessac-high.onnx --output-raw | pw-play --volume 0.8 --raw --channels 1 --rate 22050 -;`
3. observe this error:
```
Traceback (most recent call last):
  File "/nix/store/9xpdjrs8bamd4y1a2psccw795hfywqpz-piper-tts-1.3.0/bin/.piper-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/9xpdjrs8bamd4y1a2psccw795hfywqpz-piper-tts-1.3.0/lib/python3.13/site-packages/piper/__main__.py", line 178, in main
    for i, audio_chunk in enumerate(audio_stream):
                          ~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/9xpdjrs8bamd4y1a2psccw795hfywqpz-piper-tts-1.3.0/lib/python3.13/site-packages/piper/voice.py", line 215, in synthesize
    sentence_phonemes = self.phonemize(text)
  File "/nix/store/9xpdjrs8bamd4y1a2psccw795hfywqpz-piper-tts-1.3.0/lib/python3.13/site-packages/piper/voice.py", line 183, in phonemize
    _ESPEAK_PHONEMIZER = EspeakPhonemizer(self.espeak_data_dir)
  File "/nix/store/9xpdjrs8bamd4y1a2psccw795hfywqpz-piper-tts-1.3.0/lib/python3.13/site-packages/piper/phonemize_espeak.py", line 17, in __init__
    from . import espeakbridge  # avoid circular import
    ^^^^^^^^^^^^^^^^^^^^^^^^^^
ImportError: cannot import name 'espeakbridge' from 'piper' (/nix/store/9xpdjrs8bamd4y1a2psccw795hfywqpz-piper-tts-1.3.0/lib/python3.13/site-packages/piper/__init__.py)


```
### Expected behaviour

Piper is able to generate the output and send valid data to pw-play

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

This only happens after updating to piper-tts 1.3, pulling the old version resolves this issue on both of my systems.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250919.8eaee11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/081zspnjiwbq85jqhx89gkk2nbyrfg3y-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445002

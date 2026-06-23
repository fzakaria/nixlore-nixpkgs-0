From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `i686-linux.helm`
Date: Tue, 23 Jun 2026 04:43:08 +0000
Message-ID: <534469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534469
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```bash
nix build nixpkgs#legacyPackages.i686-linux.helm
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
In file included from ../../../JUCE/modules/juce_audio_formats/codecs/juce_FlacAudioFormat.cpp:138,
                 from ../../../JUCE/modules/juce_audio_formats/juce_audio_formats.cpp:104,
                 from ../../../JuceLibraryCode/include_juce_audio_formats.cpp:9:
../../../JUCE/modules/juce_audio_formats/codecs/flac/libFLAC/cpu.c: In function 'void juce::FlacNamespace::FLAC__cpu_info(FLAC__CPUInfo*)':
../../../JUCE/modules/juce_audio_formats/codecs/flac/libFLAC/cpu.c:250:17: error: '__sigemptyset' was not declared in this scope; did you mean 'sigemptyset'?
  250 |                 __sigemptyset(&sigill_sse.sa_mask);
      |                 ^~~~~~~~~~~~~
      |                 sigemptyset
Compiling include_juce_audio_formats.cpp
make[1]: *** [Makefile:895: build/intermediate/Release/include_juce_audio_formats_21d6c8f0.o] Error 1
make[1]: *** Waiting for unfinished jobs....
Compiling include_juce_audio_processors.cpp
In file included from ../../../JUCE/modules/juce_gui_basics/juce_gui_basics.h:181,
                 from ../../../JUCE/modules/juce_audio_processors/juce_audio_processors.h:56,
                 from ../../../JUCE/modules/juce_audio_processors/juce_audio_processors.cpp:40,
                 from ../../JuceLibraryCode/include_juce_audio_processors.cpp:9:
../../../JUCE/modules/juce_gui_basics/mouse/juce_LassoComponent.h: In member function 'void juce::LassoComponent<SelectableItemType>::paint(juce::Graphics&)':
../../../JUCE/modules/juce_gui_basics/mouse/juce_LassoComponent.h:203:23: warning: invalid use of incomplete type 'class juce::LookAndFeel'
  203 |         getLookAndFeel().drawLasso (g, *this);
      |         ~~~~~~~~~~~~~~^~
../../../JUCE/modules/juce_gui_basics/juce_gui_basics.h:117:7: note: forward declaration of 'class juce::LookAndFeel'
  117 | class LookAndFeel;
      |       ^~~~~~~~~~~
In file included from ../../../JUCE/modules/juce_audio_formats/codecs/juce_FlacAudioFormat.cpp:138,
                 from ../../../JUCE/modules/juce_audio_formats/juce_audio_formats.cpp:104,
                 from ../../JuceLibraryCode/include_juce_audio_formats.cpp:9:
../../../JUCE/modules/juce_audio_formats/codecs/flac/libFLAC/cpu.c: In function 'void juce::FlacNamespace::FLAC__cpu_info(FLAC__CPUInfo*)':
../../../JUCE/modules/juce_audio_formats/codecs/flac/libFLAC/cpu.c:250:17: error: '__sigemptyset' was not declared in this scope; did you mean 'sigemptyset'?
  250 |                 __sigemptyset(&sigill_sse.sa_mask);
      |                 ^~~~~~~~~~~~~
      |                 sigemptyset
Compiling include_juce_audio_utils.cpp
make[1]: *** [Makefile:869: build/intermediate/Release/include_juce_audio_formats_15f82001.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/build/source/builds/linux/VST'
make: *** [Makefile:86: vst] Error 2
In file included from ../../../JUCE/modules/juce_gui_basics/juce_gui_basics.h:181,
                 from ../../../JUCE/modules/juce_audio_utils/juce_audio_utils.h:56,
                 from ../../../JUCE/modules/juce_audio_utils/juce_audio_utils.cpp:41,
                 from ../../JuceLibraryCode/include_juce_audio_utils.cpp:9:
../../../JUCE/modules/juce_gui_basics/mouse/juce_LassoComponent.h: In member function 'void juce::LassoComponent<SelectableItemType>::paint(juce::Graphics&)':
../../../JUCE/modules/juce_gui_basics/mouse/juce_LassoComponent.h:203:23: warning: invalid use of incomplete type 'class juce::LookAndFeel'
  203 |         getLookAndFeel().drawLasso (g, *this);
      |         ~~~~~~~~~~~~~~^~
../../../JUCE/modules/juce_gui_basics/juce_gui_basics.h:117:7: note: forward declaration of 'class juce::LookAndFeel'
  117 | class LookAndFeel;
      |       ^~~~~~~~~~~
make[1]: Leaving directory '/build/source/standalone/builds/linux'
make: *** [Makefile:80: standalone] Error 2
```
### Additional context

[1j3hdsinh5g8snmqx5yz6a5zcmk3jnny-helm-0.9.0.drv](https://github.com/user-attachments/files/29233355/1j3hdsinh5g8snmqx5yz6a5zcmk3jnny-helm-0.9.0.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@magnetophon @Bot-wxt1221

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534469

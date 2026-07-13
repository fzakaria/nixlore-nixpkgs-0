From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Add predefined modules and configs for Speechd module
Date: Mon, 13 Jul 2026 17:57:32 +0000
Message-ID: <541549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541549
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to configure Speechd with the nix module system.
I later found https://github.com/NixOS/nixpkgs/issues/371533.
However I think this PR is still vaild.

Speechd is old and does not move very fast.
I have only preconfigured what I think are the most useful options.
The TTS modules that I have not configured are either abandoned or not packaged in nixpkgs.
I left them in for others to pick up later however I am willing to delete the commit where they came in. [nixos/speechd: add submodules the rest of spd modules](https://github.com/NixOS/nixpkgs/pull/541549/changes/fdbdee93287de31ce7b64d389f7f5170bd2aa605).

I other goal was to try and test that the TTS modules worked end to end with a NixOS test.

## Things done

### Sound-Icon
I packaged sound-icons which is used by Speechd and some of its modules.
It is a small set of audio files used to indicate a specific thing has happend. Like reaching the end of a line.

### Configuration
The configuration I added are based on the configs in `etc/speech-dispatcher/speechd.conf`.
- logLevel: Tells Speechd how much to log in its logfile
- logDir: This is where all log files are placed. It must be created. Done with `systemd.tmpfiles`.
- audioOutputMethod: Libao, Alsa, PulseAudio, and OSS. These where chosen because they where configured in the derivation.
- defaultModule

The freeform `config` has been renamed to `extraConfig`.

### Modules
I have added all modules in `etc/speech-dispatcher/modules`.
Many of them are a generic config because the text to speech module is not packaged in nixpkgs.
The modules where the text to speech engine is not packaged is set to be not visible.

The modules with I have configured are
- Pico
- eSpeak
- Flite
- Mary TTS
- Festival
In the future I would like to add Piper, when Speechd has a fixed version with its updated to include its `[cxxpiper](https://github.com/brailcom/speechd/blob/master/src/modules/cxxpiper.cpp)` module.

I chose these five deliberately: Festival because I use it personally and can verify it end-to-end; eSpeak, Flite, and Pico because they're existing dependencies of speechd/speech-dispatcher already in the closure; MaryTTS because it was already packaged in Nixpkgs and the config was cheap to add.

The freeform `modules` has been renamed to `extraModules`.
Freeform strings in `modules` will be passed to `extraModules` with a warning.
This will be removed in 27.05, together with the rename.

### Client
The freeform `client` has been renamed to `extraClient` to make it possible to make predefined clients in the future.

### Tests

I have made tested the functionality and modules with a NixOS test.
It tests
- Does the module appear  in `spd-say -O`. This forces an initiation of all of the modules.
- Does sound Icons work.
- Does the module produce audio. This is done with a loopback device. It test if it can speak with one and two sentences.
- Does the module produce sound with with different pitches and rates.
- The log test. Does the module place it log file in the LogDir
- Check jounalctl for errors.

Festival cannot be tested because it is not merged.
However there is a speechd test i https://github.com/NixOS/nixpkgs/pull/536089 is a blocker.

I never found a good way to test the different audio output methods.

### Blokers
- [ ] For MBROLA to work with eSpeak then https://github.com/NixOS/nixpkgs/pull/541467 is a blocker.
- [ ] Festival is configured but untested. This is because Festival is not yest merged into nixpkgs https://github.com/NixOS/nixpkgs/pull/536089.
- [ ] For Pipewire as an audio output module https://github.com/NixOS/nixpkgs/pull/470797

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541549
base-commit: dbd49a8e8b301a9716f21fc1ee005ce82e745604

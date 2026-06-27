From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Add Festival support with modules programs and service
Date: Sat, 27 Jun 2026 18:35:54 +0000
Message-ID: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

I have modified `speech-tools` to export need configuration files that Festival needs.
This is done under `$dev`.

### Wrapper
Then I have packaged Festival.
I added two wrappers. One is `withVoices`, which makes it simple to have a Festival with voices.
```nix
festival.withVoices (
  voices: with voices; [
    kal_diphone
  ])
```
This was inspired by how python3 or octave is initized.
The other wrapper is `withSiteInitConfig`.
This is the wrapper that everything else uses.
It takes three things
1. Voices, like withVoices
2. a default voice
3. extra configurations
```nix
festival.withSiteInitConfig (
  voices: with voices; [
    kal_diphone
  ]
) { defaultVoice = "us1_mbrola"; , extraSiteInit = "((Parameter.set 'Audio_Method 'Audio_Command))"}
```
`withSiteInitConfig` is the wrapper everything else build appone.

### Voices
I have packaged
- Festvox voices
- The MBROLA voices that Festvox wrote a wrapper for
- Catalan voices from Festcat
- Czech MBROLA voice with a wrapper from [Free(B)Soft](https://freebsoft.org/festival-czech)

These voices are build with a voice builder with common configuration code for all voices.

Voices can need three things
1. A binary that must be on the path (extraBinDeps)
2. A library that must be inside festivals sandbox (extraLibDeps)
3. A startup code snippet that tells Festival how to use the voice (siteInit)
All three can be passed through with the voice builder

The voice builder also has a test.
This test tests for two things
1. Can the voice produce a Wave file with content
2. Is the voice's name the same in Nix and Festival

### Modules
To make it easier to use and configure festival on NixOS, I created both a `programs.festival` and a `service.festival`.

 `programs.festival` exposes:
- enable
- package
- defaultVoice
- extraSiteInit
- speechdSupport

If Festival does not have a default voice it will give a warning.

`service.festival` is Festival in server mode. It defaults to take its configurations form `programs.festival`  and exposes:
- enable
- package
- port
- openFirewall
- extraSiteInit
- heap

### Interoperability with Speech-dispatcher

I have added a `withSpeechdSupport` in the overlay of the package.
This downloads Free(B)soft's software to get Festival to work with Speechd.
I also added a test that should test if Speechd can get sound from Festival.
From my own daily use it works with all the voices I can give it.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/536089
base-commit: 8e9c4f135e5a660eba76f9c5b827972c249b8cd0

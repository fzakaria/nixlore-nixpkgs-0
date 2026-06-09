From: "en-tangle" <en-tangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fluidsynth: Fails to find libasound_module_pcm_pipewire.so
Date: Tue, 09 Jun 2026 13:55:09 +0000
Message-ID: <529951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529951
X-GitHub-Login: en-tangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Running fluidsynth from CLI will render the following error:

```
fluidsynth: warning: Failed to set thread to high priority
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) [error.core] Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/3zqm4hxrxarx85cxd03gj5yvxkzialqj-alsa-lib-1.2.15.3/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
fluidsynth: error: Failed to open the "default" audio device
Failed to create the audio driver. Giving up.
```

Then tree in that alsa-lib dir:
```
tree /nix/store/3zqm4hxrxarx85cxd03gj5yvxkzialqj-alsa-lib-1.2.15.3/lib/
/nix/store/3zqm4hxrxarx85cxd03gj5yvxkzialqj-alsa-lib-1.2.15.3/lib/
├── libasound.la
├── libasound.so -> libasound.so.2.0.0
├── libasound.so.2 -> libasound.so.2.0.0
├── libasound.so.2.0.0
├── libatopology.la
├── libatopology.so -> libatopology.so.2.0.0
├── libatopology.so.2 -> libatopology.so.2.0.0
└── libatopology.so.2.0.0
```

Occurances in nix-store:

```
❯ find . -name libasound_module_pcm_pipewire.so
./nn129jwsznqv7k888wb05m5whpyndqrf-pipewire-1.6.2/lib/alsa-lib/libasound_module_pcm_pipewire.so
./m2kqwy3rb25dy5zi5sjl4f6raryb67y9-pipewire-1.6.5/lib/alsa-lib/libasound_module_pcm_pipewire.so
./5y8nd1yf7aq968g7671v7q0qwvq15j58-home-manager-path/lib/alsa-lib/libasound_module_pcm_pipewire.so
./8qdax0qly3vd3h12cmd1aa6jrh6hf55j-home-manager-path/lib/alsa-lib/libasound_module_pcm_pipewire.so
```

I'm installing using home-manager.


### Steps to reproduce


```
nix-shell -p fluidsynth
> fluidsynth 
FluidSynth runtime version 2.5.3
Copyright (C) 2000-2026 Peter Hanappe and others.
Distributed under the LGPL license.
SoundFont(R) is a registered trademark of Creative Technology Ltd.

fluidsynth: warning: Failed to set thread to high priority
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) [error.core] Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/3zqm4hxrxarx85cxd03gj5yvxkzialqj-alsa-lib-1.2.15.3/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
fluidsynth: error: Failed to open the "default" audio device
Failed to create the audio driver. Giving up.
```


### Expected behaviour

fluidsynth starts and can play midi files for me

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (1.7 KiB download, 4.2 KiB unpacked):
  /nix/store/jfbvwc251h73r1jdkmp2a1xylj6901x9-nix-info
copying path '/nix/store/jfbvwc251h73r1jdkmp2a1xylj6901x9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-27-generic, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/swk53wi1ic6jsrd3fqh7k8g152490c90-nixpkgs/nixpkgs`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529951

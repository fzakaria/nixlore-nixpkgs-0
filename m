From: "maninalift" <maninalift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: decent-sampler: cannot find libexpat.so.1
Date: Tue, 23 Jun 2026 13:35:25 +0000
Message-ID: <534590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534590
X-GitHub-Login: maninalift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`decent-sampler` provides both a standalone program and a VST 2/3 plugin. Under `26.05` and `unstable` I have been able to use the standalone program but the VST plugin fails to load.

I have tested loading the VST plugin in `ardour` and `bitwig` 


Under Bitwig I get the error

```
com.bitwig.flt.library.metadata.reader.exception.CouldNotReadMetadataException: could not read metadata: Failed to load VST 3 plug-in /run/current-system/sw/lib/vst3/DecentSampler.vst3: libexpat.so.1: cannot open shared object file: No such file or directory
```

Under Ardour the I  get the error

```
VST3 module-path '/nix/store/pl6ajc81yjahw675fxchlqj4ymsy6nzx-decent-sampler-1.18.1/lib/vst3/DecentSampler.vst3/Contents/x86_64-linux/DecentSampler.so'
[Info]: Scanning: /nix/store/pl6ajc81yjahw675fxchlqj4ymsy6nzx-decent-sampler-1.18.1/lib/vst3/DecentSampler.vst3
[ERROR]: Could not load VST3 plugin '/nix/store/pl6ajc81yjahw675fxchlqj4ymsy6nzx-decent-sampler-1.18.1/lib/vst3/DecentSampler.vst3/Contents/x86_64-linux/DecentSampler.so': libexpat.so.1: cannot open shared object file: No such file or directory
Cannot load VST3 module: '/nix/store/pl6ajc81yjahw675fxchlqj4ymsy6nzx-decent-sampler-1.18.1/lib/vst3/DecentSampler.vst3/Contents/x86_64-linux/DecentSampler.so'
Scan Failed.
```


### Steps to reproduce

(reproduced on `26.05` and `unstable`) with Musnix installed for audio configuration.

Use `ardour` for testing as it is OSS while `bitwig` requires a license. 

Install `decent-sampler` and `ardour` 

I apologise this is convoluted, I know there was a quicker way that I go this information before, but I can't remember how:

Open Ardour; start a new project; under the "Edit" menu, select preverences; select "VST" from the side-menu in the popup; click "Edit" next to "additional VST3 path"; click "OK"; answer "yes" to "resacan plugins now"; in the grid of plugin information, you should see "Error" in the status column next to "DecentSampler"; click on the "DecentSampler" row to see the error message.

### Expected behaviour

decent sampler plugin loads and works under Ardour and Bitwig

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Appears to be distinct from #413200 and #416829, stale bugs which report other issues loading dependencies for decent sampler VST

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534590

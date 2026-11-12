From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opencode
Date: Thu, 12 Nov 2026 13:16:41 +0000
Message-ID: <587196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587196
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. (not sure if needed to reproduce) use nix on darwin
2. Configure https proxy with TLS inspection and add CA certificate of the proxy to your config (e.g. with `config.security.pki.certificates` when using nix-darwin)
3. `nix build nixpkgs#opencode.node_modules --no-substitute --rebuild`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zisy0rd6d3rm3iwxd0gy8zfhnhl72qwi-source
source root is source
unpackPhase completed in 55 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
bun install v1.4.4 (38afee6c8)
Resolving dependencies
Resolved, downloaded and extracted [19]
warn: patches/@standard-community%2Fstandard-openapi@0.2.9.patch no longer applies (@standard-community/standard-openapi is no longer installed)
warn: patches/@ai-sdk%2Fmistral@3.0.51.patch no longer applies (@ai-sdk/mistral is no longer installed)
warn: patches/gcp-metadata@8.1.2.patch no longer applies (gcp-metadata is now 8.1.4)
warn: patches/@ai-sdk%2Fgoogle@3.0.73.patch no longer applies (@ai-sdk/google is no longer installed)
error: failed to download ghostty-web@github:anomalyco/ghostty-web#e91e38a: SELF_SIGNED_CERT_IN_CHAIN
  https://api.github.com/repos/anomalyco/ghostty-web/tarball/e91e38a
error: failed to download @parcel/watcher-darwin-arm64@2.5.1: SELF_SIGNED_CERT_IN_CHAIN
  https://registry.npmjs.org/@parcel/watcher-darwin-arm64/-/watcher-darwin-arm64-2.5.1.tgz
[...]
error: failed to download is-weakset@2.0.4: SELF_SIGNED_CERT_IN_CHAIN
  https://registry.npmjs.org/is-weakset/-/is-weakset-2.0.4.tgz
error: failed to download is-weakmap@2.0.2: SELF_SIGNED_CERT_IN_CHAIN
  https://registry.npmjs.org/is-weakmap/-/is-weakmap-2.0.2.tgz
warn: SELF_SIGNED_CERT_IN_CHAIN downloading tarball @ast-grep/cli-darwin-arm64@0.44.0

warn: SELF_SIGNED_CERT_IN_CHAIN downloading tarball @ast-grep/cli-win32-ia32-msvc@0.44.0
[...]

warn: SELF_SIGNED_CERT_IN_CHAIN downloading tarball @pkgjs/parseargs@0.11.0

Failed to install 1316 packages
```

### Additional context

The reason I did not encounter this earlier was that I downloaded the package from the binary cache.
But due to https://github.com/NixOS/nixpkgs/issues/585600 this is currently not possible.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/v7v3dncmpp062v8xw86vv2asyga4114i-source`

### Notify maintainers

@delafthi @DuskyElf @graham33 @superherointj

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587196

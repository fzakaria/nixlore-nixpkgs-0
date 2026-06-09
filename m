From: "volkland" <volkland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pi-coding-agent@0.78.0: Failure to build on aarch64-darwin
Date: Tue, 09 Jun 2026 13:59:27 +0000
Message-ID: <529953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529953
X-GitHub-Login: volkland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I tried including the pkgs.pi-coding-agent to my home-manager on macOS. The package seems to use `koffi` during the install phase but the build is not available.

### Steps to reproduce

I have a home-manager config with nixpkgs flake-locking at a799d3e3886da994fa307f817a6bc705ae538eeb. pi seems to need to be built locally.

### Expected behaviour

The package builds, the home-manager installation completes.

### Screenshots

_No response_

### Relevant log output

```console
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m

> @earendil-works/pi-coding-agent@0.78.0 build
> tsgo -p tsconfig.build.json && shx chmod +x dist/cli.js && npm run copy-assets

[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m

> @earendil-works/pi-coding-agent@0.78.0 copy-assets
> shx mkdir -p dist/modes/interactive/theme && shx cp src/modes/interactive/theme/*.json dist/modes/interactive/theme/ && shx mkdir -p dist/modes/interactive/assets && shx cp src/modes/interactive/assets/*.png dist/modes/interactive/assets/ && shx mkdir -p dist/core/export-html/vendor && shx cp src/core/export-html/template.html src/core/export-html/template.css src/core/export-html/template.js dist/core/export-html/ && shx cp src/core/export-html/vendor/*.js dist/core/export-html/vendor/

Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing npmInstallHook
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m

removed 201 packages, changed 2 packages, and audited 156 packages in 495ms

21 packages are looking for funding
  run `npm fund` for details

found [32m[1m0[22m[39m vulnerabilities
find: '/nix/store/af4p0gr07zbmvi83ac0al23w3a79yxd8-pi-coding-agent-0.78.0/lib/node_modules/pi-monorepo/node_modules/koffi/build/koffi': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.3`
 - channels(root): `"nixpkgs"`
 - channels($user): `"home-manager-23.05.tar.gz, nixpkgs-23.05"`
 - nixpkgs: `/nix/store/pdxqlh8rspsxa23jb8n3hwsi6qhr1jii-nixpkgs-23.05/nixpkgs`

The environment uses a recent flake, see above.

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@Munksgaard 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529953

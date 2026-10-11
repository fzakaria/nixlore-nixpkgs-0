From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: go-mockery
Date: Sun, 11 Oct 2026 15:14:44 +0000
Message-ID: <572848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572848
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- `nix build .#sesh`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vrlv5sg9z041kz82fnr9qr2mzmb6grd5-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in e2e
e2e/test_infinite_mocking.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
e2e/test_mockery_generation.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
e2e/test_missing_interface/run.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
e2e/run_all.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./.
go: downloading github.com/knadh/koanf/parsers/yaml v1.1.0
go: downloading golang.org/x/tools v0.49.0
go: downloading github.com/spf13/cobra v1.10.2
go: downloading gopkg.in/yaml.v3 v3.0.1
go: downloading github.com/jedib0t/go-pretty/v6 v6.7.8
go: downloading github.com/rs/zerolog v1.34.0
go: downloading github.com/knadh/koanf/v2 v2.3.2
go: downloading github.com/knadh/koanf/providers/structs v1.0.0
go: downloading golang.org/x/term v0.40.0
go: downloading github.com/spf13/pflag v1.0.10
go: downloading github.com/brunoga/deep v1.3.1
go: downloading github.com/go-viper/mapstructure/v2 v2.5.0
go: downloading github.com/knadh/koanf/providers/env v1.1.0
go: downloading github.com/knadh/koanf/providers/file v1.2.1
go: downloading github.com/knadh/koanf/providers/posflag v1.0.1
go: downloading github.com/xeipuuv/gojsonschema v1.2.0
go: downloading go.yaml.in/yaml/v3 v3.0.4
go: downloading github.com/fatih/structs v1.1.0
go: downloading github.com/knadh/koanf/maps v0.1.2
go: downloading golang.org/x/sys v0.47.0
go: downloading github.com/mitchellh/copystructure v1.2.0
go: downloading github.com/huandu/xstrings v1.5.0
go: downloading golang.org/x/exp v0.0.0-20260212183809-81e46e3db34a
go: downloading github.com/fsnotify/fsnotify v1.9.0
go: downloading github.com/mattn/go-colorable v0.1.14
go: downloading github.com/mitchellh/reflectwalk v1.0.2
go: downloading github.com/xeipuuv/gojsonreference v0.0.0-20180127040603-bd5ef7bd5415
go: downloading github.com/mattn/go-isatty v0.0.20
go: downloading github.com/xeipuuv/gojsonpointer v0.0.0-20190905194746-02993c407bfb
go: downloading github.com/mattn/go-runewidth v0.0.19
go: downloading golang.org/x/text v0.34.0
go: downloading github.com/clipperhouse/uax29/v2 v2.2.0
go: downloading golang.org/x/sync v0.22.0
go: downloading golang.org/x/mod v0.39.0
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
task: [mocks.remove.unix] find . -name '*_mock.go' -o -name 'mock_*_test.go' -o -name "mocks_moq.go"  -o -name 'mocks_test.go' -o -name 'mocks_*_test.go' -o -name 'mocks_matryer_*.go' -o -name 'mocks.go' | xargs -r rm
task: [mocks.remove.unix] rm -rf mocks/
task: [mocks.generate.testify] MOCKERY_CONFIG=./.mockery_testify.yml GOWORK=off go run .
task: [mocks.generate.matryer] MOCKERY_CONFIG=./.mockery_matryer.yml GOWORK=off go run .
2026-10-11T15:05:56.130307597Z INF Starting mockery config-file=./.mockery_matryer.yml version=v0.0.0-dev
2026-10-11T15:05:56.130345632Z INF Parsing configured packages... version=v0.0.0-dev
2026-10-11T15:05:56.170336142Z INF Starting mockery config-file=./.mockery_testify.yml version=v0.0.0-dev
2026-10-11T15:05:56.170384273Z INF Parsing configured packages... version=v0.0.0-dev
2026-10-11T15:05:56.266688833Z ERR encountered error when loading package error="/build/source/internal/fixtures/embedded_types/service.go:3:8: could not import context (reading /build/go-cache/16/16d7426311830f53869cc8722ab1bcb3419c71216fa9c306d75d02f25431fbee-d: internal error in importing \"context\" (cannot decode \"context\", export data version 5 is greater than maximum supported version 4); please report an issue)" version=v0.0.0-dev
2026-10-11T15:05:56.266741940Z ERR unable to parse packages error="error occurred when loading packages" version=v0.0.0-dev
2026-10-11T15:05:56.266750478Z FTL app failed error="error occurred when loading packages" version=v0.0.0-dev
exit status 1
2026-10-11T15:05:56.837214589Z ERR encountered error when loading package error="/nix/store/s3i4lkb8m4cnijakqn8mb6rhp0qbaiyj-go-1.27.2/share/go/src/io/io.go:16:2: could not import errors (reading /build/go-cache/64/64bcccb3b27500a3a0f6fdc79a672810d6683ea360fbc5f9d7df4b0383c2cf74-d: internal error in importing \"errors\" (cannot decode \"errors\", export data version 5 is greater than maximum supported version 4); please report an issue)" version=v0.0.0-dev
2026-10-11T15:05:56.837257280Z ERR encountered error when loading package error="/nix/store/s3i4lkb8m4cnijakqn8mb6rhp0qbaiyj-go-1.27.2/share/go/src/io/io.go:17:2: could not import sync (reading /build/go-cache/27/2736f9ab4399cc1406d9b685507448a397c14245acf9169e7b8bd2fa26d095bb-d: internal error in importing \"sync\" (cannot decode \"sync\", export data version 5 is greater than maximum supported version 4); please report an issue)" version=v0.0.0-dev
2026-10-11T15:05:56.837267713Z ERR encountered error when loading package error="/nix/store/s3i4lkb8m4cnijakqn8mb6rhp0qbaiyj-go-1.27.2/share/go/src/io/pipe.go:22:4: a.Lock undefined (type *onceError has no field or method Lock)" version=v0.0.0-dev
2026-10-11T15:05:56.837275498Z ERR encountered error when loading package error="/nix/store/s3i4lkb8m4cnijakqn8mb6rhp0qbaiyj-go-1.27.2/share/go/src/io/pipe.go:23:10: a.Unlock undefined (type *onceError has no field or method Unlock)" version=v0.0.0-dev
2026-10-11T15:05:56.837284286Z ERR encountered error when loading package error="/nix/store/s3i4lkb8m4cnijakqn8mb6rhp0qbaiyj-go-1.27.2/share/go/src/io/pipe.go:30:4: a.Lock undefined (type *onceError has no field or method Lock)" version=v0.0.0-dev
2026-10-11T15:05:56.837291353Z ERR encountered error when loading package error="/nix/store/s3i4lkb8m4cnijakqn8mb6rhp0qbaiyj-go-1.27.2/share/go/src/io/pipe.go:31:10: a.Unlock undefined (type *onceError has no field or method Unlock)" version=v0.0.0-dev
2026-10-11T15:05:56.837298300Z ERR unable to parse packages error="error occurred when loading packages" version=v0.0.0-dev
2026-10-11T15:05:56.837305282Z FTL app failed error="error occurred when loading packages" version=v0.0.0-dev
exit status 1
task: Failed to run task "test.ci": task: Failed to run task "mocks": task: Failed to run task "mocks.generate": task: Failed to run task "mocks.generate.matryer": exit status 1
```

### Additional context

`nix build .#go-mockery` works but not `nix build .#sesh`

Hydra can reproduce the sesh build failure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261008.e7439b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/pv4fw1aawdakpl2gx9iv3z8ag8r03qs1-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/572848

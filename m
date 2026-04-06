From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: goose-cli
Date: Mon, 06 Apr 2026 12:37:03 +0000
Message-ID: <507256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507256
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

When I run `nix-shell -p goose-cli` I get the same error output as Hydra does in following log:

https://hydra.nixos.org/build/324224403/nixlog/2/tail

   ```
Compiling goose-cli v1.23.2 (/build/source/crates/goose-cli)
error: queries overflow the depth limit!
  |
  = help: consider increasing the recursion limit by adding a `#![recursion_limit = "256"]` attribute to your crate (`server_test`)
  = note: query depth increased by 130 when computing layout of `{async block@crates/goose-acp/tests/common_tests/../fixtures/mod.rs:404:31: 404:41}`

error: could not compile `goose-acp` (test "server_test") due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: Cannot build '/nix/store/6f3vqh9r91c8hfdmd18pf9x3l65ggfq8-goose-cli-1.23.2.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/3xy4y487sick6644n69pdqqs8j497g52-goose-cli-1.23.2
       Last 25 log lines:
       >    Compiling opentelemetry-proto v0.27.0
       >    Compiling oauth2 v5.0.0
       >    Compiling opentelemetry-http v0.27.0
       >    Compiling opentelemetry-otlp v0.27.0
       >    Compiling jsonschema v0.30.0
       >    Compiling aws-runtime v1.5.17
       >    Compiling aws-sdk-sso v1.91.0
       >    Compiling aws-sdk-ssooidc v1.93.0
       >    Compiling aws-sdk-sts v1.95.0
       >    Compiling aws-sdk-sagemakerruntime v1.93.0
       >    Compiling aws-sdk-bedrockruntime v1.120.0
       >    Compiling aws-config v1.8.12
       >    Compiling goose-mcp v1.23.2 (/build/source/crates/goose-mcp)
       >    Compiling goose v1.23.2 (/build/source/crates/goose)
       >    Compiling goose-acp v1.23.2 (/build/source/crates/goose-acp)
       >    Compiling goose-bench v1.23.2 (/build/source/crates/goose-bench)
       >    Compiling goose-server v1.23.2 (/build/source/crates/goose-server)
       >    Compiling goose-cli v1.23.2 (/build/source/crates/goose-cli)
       > error: queries overflow the depth limit!
       >   |
       >   = help: consider increasing the recursion limit by adding a `#![recursion_limit = "256"]` attribute to your crate (`server_test`)
       >   = note: query depth increased by 130 when computing layout of `{async block@crates/goose-acp/tests/common_tests/../fixtures/mod.rs:404:31: 404:41}`
       >
       > error: could not compile `goose-acp` (test "server_test") due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/6f3vqh9r91c8hfdmd18pf9x3l65ggfq8-goose-cli-1.23.2.drv
```
`
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324224403/nixlog/2/tail

### Relevant log output

```console
Compiling goose-test v1.23.2 (/build/source/crates/goose-test)
error: queries overflow the depth limit!
  |
  = help: consider increasing the recursion limit by adding a `#![recursion_limit = "256"]` attribute to your crate (`server_test`)
  = note: query depth increased by 130 when computing layout of `{async block@crates/goose-acp/tests/common_tests/../fixtures/mod.rs:404:31: 404:41}`

error: could not compile `goose-acp` (test "server_test") due to 1 previous error
warning: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

`⋉ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11-cachyos, NixOS, 26.05 (Yarara), 26.05.20260401.6201e20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.17.2) 2.33.3`
 - nixpkgs: `/nix/store/hswly4rm0a0z3fdkx5jcnsxfikdba9l1-source`
`

### Notify maintainers

@cloudripper 
@thardin
@brittonr 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507256

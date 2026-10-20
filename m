From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awscli: 1.44.21 -> 1.46.1
Date: Tue, 20 Oct 2026 21:43:42 +0000
Message-ID: <576559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576559
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix `awscli`'s failed builds on `master` by updating it to `1.46.1`.
this also makes `awscli`'s bundled botocore (see below) use the nixpkgs certificate bundle, like `awscli2` does.
this is a follow-up to @marijanp's update in #547241, which was closed without merging.

the botocore and s3transfer updates landed separately in #554025, leaving awscli at `1.44.21`. the build for `awscli` on master fails `pythonRuntimeDepsCheck`

| dependency | awscli 1.44.21 requires | master provides |
| --- | --- | --- |
| botocore | `==1.42.31` | `1.43.79` |
| s3transfer | `>=0.16.0,<0.17.0` | `0.19.2` |

#547241 proposed awscli `1.45.56`, but that release requires botocore `1.43.56`, so its patch no longer matches master. this continues that work with `1.46.1`, which has deps that match the versions `awscli` asks for.

**starting at `1.46.0`, AWS CLI includes its own copies of botocore and s3transfer. this update uses those bundled copies instead of the separately packaged nixpkgs versions and removes the shared-version check.**

i recognize that we might want to use the nixpkgs version instead, and not use the bundled AWS CLI ones. happy to change my approach if this is desired.

however, this means that i don't have to touch the nixpkgs versions of the deps, bringing us from thousands of rebuilds to 4, and allowing this PR to target master instead of staging.

the package now declares `jmespath`, `python-dateutil`, and `urllib3` directly. as mentioned above, we patch the bundled `botocore` to use nixpkgs's certificate bundle.

[changelog](https://github.com/aws/aws-cli/blob/1.46.1/CHANGELOG.rst)

### verification

| check | baseline | this branch |
| --- | --- | --- |
| `nix-build -A awscli --no-out-link` | fails both dependency constraints above | passes, including runtime-dependency and install/version checks |
| `aws --version` | no package produced by baseline build | `aws-cli/1.46.1 Python/3.14.8 Linux/7.2.9 botocore/1.43.62` |

additional basic checks passed: generating example command input for Amazon EC2 without contacting AWS, displaying S3 help, and completing S3 commands in the shell. an `aws s3 cp` upload/download test against a local HTTP test server returned the same bytes that were uploaded; it did not contact Amazon S3.

bundled botocore's certificate file matches the nixpkgs trusted certificate bundle and loads into Python's TLS configuration. this does not test an HTTPS connection to AWS.

no real AWS account, other platform, full upstream test suite, or `nixpkgs-review` was used. there are no `passthru.tests` on this package.

this change, commit message, PR description, and temporary smoke fixture were prepared with Hermes Agent (`openai/gpt-6.1-sol`). this PR has been reviewed by me, a human, after the agent finished its work.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576559
base-commit: 3f4591152433c6a86b4fa2ec32d50e099986136b

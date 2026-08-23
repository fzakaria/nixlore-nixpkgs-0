From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Sun, 23 Aug 2026 12:25:06 +0000
Message-ID: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Closes #542343 (see https://github.com/NixOS/nixpkgs/pull/555729/changes#diff-acc055fd13bfb3b6051219bc66b0f1e1241eb18f1fc21c01f65bcf3ad6323891)
Closes #524710

Unblocks #554800 #553627

- Added `lockfileVersion` to `yarn-berry` so that it can be referenced by other derivations when modifying lockfiles. The value is confirmed in `checkPhase` so when upstream updates it again Yarn will fail to build.
- Using `YARN_LOCKFILE_VERSION_PLACEHOLDER` within dependant's patch files to prevent the need to modify them when upstream bumps the lockfile version again
- Apply dependant's patch files with the `postFetch` hook of `fetchFromGitHub` to prevent update scripts from breaking

----

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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



### Build status


| package                                                                                                                             | `x86_64-linux` | `aarch64-linux` | `aarch64-darwin` |
| ----------------------------------------------------------------------------------------------------------------------------------- | -------------- | --------------- | ---------------- |
| [actual-server](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443218736)                                               | ✅             | ✅              | ❌[^1]           |
| [affine](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443409094)                                                      | ✅[^2]         | ✅[^2]          | ✅               |
| [anki](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443218736)                                                        | ✅             | ✅              | ❌[^3]           |
| [aws-cdk-cli](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                 | ✅             | ✅              | ✅               |
| bitfocus-companion                                                                                                                  | ✅[^4]         | ✅[^4]          | N/A              |
| [cockpit-zfs](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                 | ✅             | ✅              | N/A              |
| [corepack](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                    | ✅             | ✅              | ✅               |
| [dokieli](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                     | ✅             | ✅              | ✅               |
| [eas-cli](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                     | ✅             | ✅              | ✅               |
| electron                                                                                                                            | ⚠️[^5]         | ⚠️[^5]          | N/A[^6]          |
| electron-fiddle                                                                                                                     | ✅[^7]         | ✅[^7]          | N/A              |
| [gitbeaker-cli](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443218736)                                               | ✅             | ❌[^8]          | ✅               |
| [grafana](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                     | ✅             | ✅              | ✅               |
| [hedgedoc](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                    | ✅             | ✅              | N/A              |
| [home-assistant-custom-lovelace-modules.advanced-camera-card](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868) | ✅             | ✅              | ✅               |
| [home-assistant-custom-lovelace-modules.horizon-card](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)         | ✅             | ✅              | ✅               |
| [insulator2](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                  | ✅             | ✅              | N/A              |
| [joplin-cli](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                  | ✅             | ✅              | ✅               |
| [joplin-desktop](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443409094)                                              | ✅[^9]         | ✅[^9]          | ✅               |
| [koito.client](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                | ✅             | ✅              | ✅               |
| [learn6502](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                   | ✅             | ✅              | N/A              |
| [linkwarden](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                  | ✅             | N/A             | N/A              |
| [losslesscut](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443153562)                                                 | ✅[^10]        | ✅[^10]         | ❌[^11]          |
| [mastodon](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                    | ✅             | ✅              | N/A              |
| [napi-rs-cli_3](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                               | ✅             | ✅              | ✅               |
| [outline](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                     | ✅             | ✅              | N/A              |
| [peacock](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                     | ✅             | ✅              | N/A              |
| [pgadmin4](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                    | ✅             | ✅              | ✅               |
| [prettier](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                    | ✅             | ✅              | ✅               |
| [proton-authenticator](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                        | ✅             | ✅              | ✅               |
| [python3Packages.locust.webui](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                | ✅             | ✅              | ✅               |
| [r2modman](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443409094)                                                    | ✅[^12]        | ✅[^12]         | ✅               |
| rocketchat-desktop                                                                                                                  | ✅[^13]        | ✅[^13]         | N/A              |
| [synapse-admin](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                               | ✅             | ✅              | ✅               |
| [tilt](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                        | ✅             | ✅              | ✅               |
| [uppy-companion](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                              | ✅             | ✅              | N/A              |
| [vultisig-cli](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868)                                                | ✅             | ✅              | ✅               |
| [ytmdesktop](https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443409094)                                                  | ✅[^14]        | ✅[^14]         | ✅               |

[^1]: actual-server on Darwin fails on latest unstable too https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33098429235
[^2]: affine depends on Electron which takes more than 6 hours to build on Linux so I made a special derivation to confirm it builds fine with a cached version: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062788761 
[^3]: anki on Darwin fails on latest unstable too https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33083022085/job/98555060676
[^4]: bitfocus-companion depends on Electron which takes more than 6 hours to build on Linux so I made a special derivation to confirm it builds fine with a cached version: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062702405
[^5]: electron on Linux is built from source and takes longer than 6 hours to build; without the changes in the electron folder build fails in less than 10 minutes: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33102956489/job/98625220517; with the changes we hit the GitHub Actions timeout: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33101431626
[^6]: electron on Darwin uses a binary distribution which doesn't depend on Yarn
[^7]: electron-fiddle depends on Electron which takes more than 6 hours to build on Linux so I made a special derivation to confirm it builds fine with a cached version: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33099485089
[^8]: gitbeaker-cli on `aarch64-linux` fails on latest unstable too https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33054645174/job/98458281721
[^9]: joplin-desktop depends on Electron which takes more than 6 hours to build on Linux so I made a special derivation to confirm it builds fine with a cached version: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062730441
[^10]: losslesscut depends on Electron which takes more than 6 hours to build on Linux so I made a special derivation to confirm it builds fine with a cached version: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062563720
[^11]: losslesscut on Darwin fails on latest unstable too https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33104512452/job/98630649835
[^12]: r2modman depends on Electron which takes more than 6 hours to build on Linux so I made a special derivation to confirm it builds fine with a cached version: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062764831
[^13]: rocketchat-desktop depends on Electron which takes more than 6 hours to build on Linux so I made a special derivation to confirm it builds fine with a cached version: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062539037
[^14]: ytmdesktop depends on Electron which takes more than 6 hours to build on Linux so I made a special derivation to confirm it builds fine with a cached version: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062815570

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555729
base-commit: d825874f5264f3599c621b6aae2d388cc8418387

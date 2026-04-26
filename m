From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Sun, 26 Apr 2026 17:16:48 +0000
Message-ID: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update to https://github.com/yarnpkg/berry/releases/tag/%40yarnpkg%2Fcli%2F4.14.1 4.14.1

Closes #513716
Closes #513717
Closes #513733

Yarn 4.14 changed the default setting `enableScripts` from `true` to `false` and raised the metadata version to 9 in https://github.com/yarnpkg/berry/pull/7089

Yarn 4.14 also introduced a new `approvedGitRepositories` setting in https://github.com/yarnpkg/berry/pull/7091 which is required to fetch packages over Git.

The metadata version bump was causing all packages that depend on Yarn to fail to build. In this PR I've updated Yarn to 4.14.1 and per https://github.com/NixOS/nixpkgs/issues/513716#issuecomment-4322440393 patched all dependents to reverse the new defaults and bump the metadata version until the packages update Yarn in upstream. The `yarn.lock` updates required new hashes for the offline caches.

Also added package tests for yarn-berry_4 and yarn-berry_3. I chose packages based on the following criteria:

- Packages support both Linux and Darwin
- Packages do not have heavy dependencies like Electron or Python
- Packages are not marked as broken
- Package licenses are not unfree

### Build status

|package|`x86_64-linux`|`aarch64-linux`|`x86_64-darwin`|`aarch64-darwin`|
|-|-|-|-|-|
| [actual-server](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126553807) | ✅ | ✅ | ✅ | ✅ |
| [affine](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25133650481) | ✅[^1] | ✅[^1] | ✅ | ✅ |
| [anki](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25127939413) | ✅ | ✅ | ❌[^2] | ❌[^2] |
| [ansible-language-server](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25129789483) | ✅ | ✅ | ✅ | ✅ |
| [cockpit-zfs](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25124648318) | ✅ | ✅ | N/A | N/A |
| [corepack](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126553807) | ✅ | ✅ | ✅ | ✅ |
| [dokieli](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126553807) | ✅ | ✅ | ✅ | ✅ |
| [eas-cli](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126553807) | ✅ | ✅ | ✅ | ✅ |
| electron | ⚠️[^3] | ⚠️[^3] | N/A[^4] | N/A[^4] |
| [element-call](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126299136) | ✅ | ✅ | ✅ | ✅ |
| [gitbeaker-cli](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25124648318) | ✅ | ❌[^5] | ❌[^5] | ✅ |
| [grafana](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126299136) | ✅ | ✅ | ✅ | ✅ |
| [hedgedoc](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126299136) | ✅ | ✅ | N/A | N/A |
| [home-assistant-custom-lovelace-modules.advanced-camera-card](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126506136/job/73640897047) | ✅ | ✅ | ✅ | ✅ |
| [home-assistant-custom-lovelace-modules.horizon-card](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126506136/job/73640897047) | ✅ | ✅ | ✅ | ✅ |
| [insulator2](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25124648318) | ✅ | ✅ | N/A | N/A |
| [joplin-cli](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126299136) | ✅ | ✅ | ✅ | ✅ |
| [joplin-desktop](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126223048/job/73639889870) | ✅[^6] | ✅[^6] | ✅ | ✅ |
| [katex](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126553807) | ✅ | ✅ | ✅ | ✅ |
| [learn6502](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25124648318) | ✅ | ✅ | N/A | N/A |
| [linkwarden](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25124648318) | ✅ | N/A | N/A | N/A |
| [mastodon](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25124648318) | ✅ | ✅ | N/A | N/A |
| [outline](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25124648318) | ✅ | ✅ | N/A | N/A |
| [peacock](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25124648318) | ✅ | ✅ | N/A | N/A |
| [pgadmin4](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126553807) | ✅ | ✅ | ✅ | ✅ |
| [prettier](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126553807) | ✅ | ✅ | ✅ | ✅ |
| [python3Packages.locust.webui](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126506136/job/73640897047) | ✅ | ✅ | ✅ | ✅ |
| [r2modman](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25133650481) | ✅[^7] | ✅[^7] | ✅ | ✅ |
| [rocketchat-desktop](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25133650481) | ✅[^8] | ✅[^8] | N/A | N/A |
| [synapse-admin](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126299136) | ✅ | ✅ | ✅ | ✅ |
| [tilt](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126506136/job/73640897047) | ✅ | ✅ | ✅ | ✅ |
| [uppy-companion](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126506136/job/73640897047) | ✅ | ✅ | N/A | N/A |
| [vultisig-cli](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126506136/job/73640897047) | ✅ | ✅ | ✅ | ✅ |
| [ytmdesktop](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25133650481) | ✅[^9] | ✅[^9] | ✅ | ✅ |

[^1]: affine depends on electron so I wasn't able to run nixpkgs-review-gha on it but I made a modified derivation that depends on electron from hydra and it built successfully: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25131701760
[^2]: anki doesn't build on latest unstable on Darwin: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25079600750
[^3]: electron [on Linux reached the nixpkgs-review-gha 6 hour timeout limit](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/24991039012) but [without the patches builds fail within 10 minutes](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25127408943)
[^4]: electron on Darwin uses a binary distribution which doesn't depend on Yarn
[^5]: gitbeaker-cli doesn't build on `aarch64-linux` and `x86_64-darwin` on latest unstable: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25079844025
[^6]: joplin-desktop depends on electron so I wasn't able to run nixpkgs-review-gha on it but I made a modified derivation that depends on electron from hydra and it built successfully: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25131636676
[^7]: r2modman depends on electron so I wasn't able to run nixpkgs-review-gha on it but I made a modified derivation that depends on electron from hydra and it built successfully: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25132719441
[^8]: rocketchat-desktop depends on electron so I wasn't able to run nixpkgs-review-gha on it but I made a modified derivation that depends on electron from hydra and it built successfully: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25130551426/job/73655318227
[^9]: ytmdesktop depends on electron so I wasn't able to run nixpkgs-review-gha on it but I made a modified derivation that depends on electron from hydra and it built successfully: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25131681421

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513745
base-commit: 5256cc66e5c9082055a4e5ee63ee86011b8f7fae

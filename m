From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yarn-zpm: 6.0.0-rc.16 -> 6.0.0-rc.18
Date: Sat, 25 Apr 2026 05:57:44 +0000
Message-ID: <513276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513276
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update https://github.com/yarnpkg/zpm/releases/tag/v6.0.0-rc.18

Tested on `aarch64-darwin`:
```console
$ nix-build -A yarn-zpm
/nix/store/3k4k0g7gxi1dimisyaxs84jzflg745nr-yarn-zpm-6.0.0-rc.18
$ cd /tmp
$ mkdir test-package
$ cd test-package
$ /nix/store/3k4k0g7gxi1dimisyaxs84jzflg745nr-yarn-zpm-6.0.0-rc.18/bin/yarn -v
6.0.0-rc.18.local
$ /nix/store/3k4k0g7gxi1dimisyaxs84jzflg745nr-yarn-zpm-6.0.0-rc.18/bin/yarn init
➤ · Yarn 6.0.0-rc.18.local
➤ ┌ Installing packages
➤ └ Completed in 1ms
➤ ┌ Linking the project
➤ └ Completed in 3ms
$ /nix/store/3k4k0g7gxi1dimisyaxs84jzflg745nr-yarn-zpm-6.0.0-rc.18/bin/yarn add express
➤ · Yarn 6.0.0-rc.18.local
➤ ┌ Installing packages
➤ │ Resolved 83 packages, fetched 1 package (11.16 KiB)
➤ └ Completed in 625ms
➤ ┌ Linking the project
➤ └ Completed in 4ms
$ nix shell nixpkgs#nodejs --command /nix/store/3k4k0g7gxi1dimisyaxs84jzflg745nr-yarn-zpm-6.0.0-rc.18/bin/yarn node -p "require('express/package.json').version"
5.2.1
$ cat package.json 
{
  "dependencies": {
    "express": "^5.2.1"
  },
  "name": "test-package",
  "packageManager": "yarn@6.0.0-rc.18.local",
  "type": "module"
}
$ mv yarn.lock yarn-lock.json
$ nix shell nixpkgs#nodejs --command /nix/store/3k4k0g7gxi1dimisyaxs84jzflg745nr-yarn-zpm-6.0.0-rc.18/bin/yarn node -p "require('./yarn-lock.json').__metadata"
{ version: 9 }
$ nix shell nixpkgs#nodejs --command /nix/store/3k4k0g7gxi1dimisyaxs84jzflg745nr-yarn-zpm-6.0.0-rc.18/bin/yarn node -p "Object.keys(require('./yarn-lock.json').entries).find(i => i.includes('express'))"
express@npm:^5.2.1
```
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/513276
base-commit: 252c21ca7b5a6d17e67220834419070a841b59dd

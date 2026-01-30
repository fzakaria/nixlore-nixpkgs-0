From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yarn-zpm: init at 6.0.0-rc.13
Date: Fri, 30 Jan 2026 17:02:54 +0000
Message-ID: <485402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485402
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


https://yarn6.netlify.app/blog/2026-01-28-yarn-6-preview/

https://github.com/yarnpkg/zpm/

https://github.com/user-attachments/assets/f85029e0-1933-4cc5-af1b-69b6f720c140

Tested manually on `aarch64-darwin` with the following commands:
```console
$ nix-build -A yarn-zpm
/nix/store/0s0474ja75s8kp7qqfwi451946sc3zgs-yarn-zpm-6.0.0-rc.13
$ cd /tmp
$ mkdir test-package
$ cd test-package
$ /nix/store/0s0474ja75s8kp7qqfwi451946sc3zgs-yarn-zpm-6.0.0-rc.13/bin/yarn -v
6.0.0-rc.13.local
$ /nix/store/0s0474ja75s8kp7qqfwi451946sc3zgs-yarn-zpm-6.0.0-rc.13/bin/yarn init
➤ · Yarn 6.0.0-rc.13.local
➤ ┌ Installing packages
➤ └ Completed in 3ms
➤ ┌ Linking the project
➤ └ Completed in 4ms
$ /nix/store/0s0474ja75s8kp7qqfwi451946sc3zgs-yarn-zpm-6.0.0-rc.13/bin/yarn add express
➤ · Yarn 6.0.0-rc.13.local
➤ ┌ Installing packages
➤ │ Resolved 82 packages
➤ └ Completed in 1s 220ms
➤ ┌ Linking the project
➤ └ Completed in 6ms
$ nix shell nixpkgs#nodejs --command /nix/store/0s0474ja75s8kp7qqfwi451946sc3zgs-yarn-zpm-6.0.0-rc.13/bin/yarn node -p "require('express/package.json').version"
5.2.1
$ cat package.json 
{
  "dependencies": {
    "express": "^5.2.1"
  },
  "name": "test-package"
}
$ mv yarn.lock yarn-lock.json
$ nix shell nixpkgs#nodejs --command /nix/store/0s0474ja75s8kp7qqfwi451946sc3zgs-yarn-zpm-6.0.0-rc.13/bin/yarn node -p "require('./yarn-lock.json').__metadata"
{ version: 9 }
$ nix shell nixpkgs#nodejs --command /nix/store/0s0474ja75s8kp7qqfwi451946sc3zgs-yarn-zpm-6.0.0-rc.13/bin/yarn node -p "Object.keys(require('./yarn-lock.json').entries).find(i => i.includes('express'))"
express@npm:^5.2.1
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485402
base-commit: 0ab0efbb71199b632b78728602d6495c31ce88ad

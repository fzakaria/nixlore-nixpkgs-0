From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] import-npm-lock: fixes to correctly package Git dependencies
Date: Tue, 19 May 2026 21:51:53 +0000
Message-ID: <522083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522083
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to use `importNpmLock.buildNodeModules` with an NPM dependency from a (public) GitHub repository, I ran into a few issues.

1.  I needed to pass `allRefs = true;` to the fetcher, but `buildNodeModules` does not expose `fetcherOpts` (unlike `importNpmLock`).
2.  My `package-lock.json` file contains a URL along the lines of `git+https://...`,  but `fetchGit` adds an extra `git+`, causing it to break. We therefore need to remove the `git+` prefix.
3.  The resulting `node_modules` directory contained a symbolic link to the built dependency, outside the `node_modules` directory. This meant that node.js would not honor the dependency's transient dependencies, as after following the symlink, it was not within the `node_modules` confines.

This therefore includes patches for all of the above:

1.  Add `fetcherOpts` and `packageSourceOverrides` to `buildNodeModules`.
2.  Remove the `git+` prefix when calling `fetchGit`.
3.  Replace symlinks with copies where necessary.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522083
base-commit: a261cd281828ee76231583b48483683524b2be9d

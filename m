From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pgadmin4: 9.14 -> 9.16
Date: Sun, 21 Jun 2026 09:40:19 +0000
Message-ID: <533864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533864
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pgadmin-org/pgadmin4/compare/REL-9_14...REL-9_16
Changelog: https://www.pgadmin.org/docs/pgadmin4/9.15/release_notes_9_16.html

This update requires at least yarn 4.15. It includes a patch to increase the version manifest, which is needed for yarn 4.16.

Both yarn versions are not yet updated in nixpkgs, but the current version 4.14 leads to a build failure during linking:
```
Building the web frontend...
Executing yarnBerryConfigHook
Validating consistency between /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/source/web/yarn.lock and /nix/store/j80hfrs2jk9vjbn862r5ny9lxpmp0fic-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: · Yarn 4.14.1
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed
➤ YN0000: ┌ Post-resolution validation
➤ YN0060: │ react is listed by your project with version 19.2.5 (p63559e), which doesn't satisfy what react-aspen and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react-dom is listed by your project with version 19.2.5 (p3e1e2e), which doesn't satisfy what react-aspen and other dependencies request (but they have non-overlapping ranges!).
➤ YN0002: │ root-workspace-0b6124@workspace:. doesn't provide @mui/system (p235ee2), requested by @mui/x-date-pickers.
➤ YN0002: │ root-workspace-0b6124@workspace:. doesn't provide aspen-core (p9254ff), requested by aspen-decorations.
➤ YN0002: │ root-workspace-0b6124@workspace:. doesn't provide eve (pb7aebf), requested by snapsvg-cjs.
➤ YN0086: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code.
➤ YN0086: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT Packing react-data-grid@https://github.com/pgadmin-org/react-data-grid.git#commit=8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 from sources
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT No package manager configuration detected; defaulting to Yarn
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: CHANGELOG.md
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: LICENSE
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: README.md
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: lib/bundle.js
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: lib/bundle.js.map
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: lib/index.d.ts
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: lib/index.js
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: lib/index.js.map
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: lib/styles.css
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: lib/styles.css.map
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: Package archive generated in /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006/package.tgz
➤ YN0000: │ /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/xfs-162cc006 STDOUT ➤ YN0000: Done in 0s 62ms
(node:69170) Warning: File descriptor 20 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ YN0000: └ Completed in 2s 41ms
➤ YN0000: ┌ Link step
➤ YN0001: │ Error: While persisting /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/source/web/.yarn/cache/react-new-window-npm-1.0.1-6d12ce3785-1a4367d6ff.zip/node_modules/react-new-window/ -> /nix/var/nix/b/4r01xzaakpzm5s1ikcdzbi7zd8/source/web/node_modules/react-new-window EBADF: bad file descriptor, close
➤ YN0000: └ Completed in 4s 881ms
➤ YN0000: · Failed with errors in 7s 95ms
```
See yarn update: https://github.com/NixOS/nixpkgs/pull/524710

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533864
base-commit: 78bec45d29ee3dfb8a7444673b978ac909dc7b63

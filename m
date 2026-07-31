From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Fri, 31 Jul 2026 02:21:41 +0000
Message-ID: <547612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Draft until the stable release~~ EDIT: released now
https://github.com/pnpm/pnpm/releases/tag/v12.0.0
https://github.com/pnpm/pnpm/releases/tag/v12.1.0
https://github.com/pnpm/pnpm/releases/tag/v12.2.0
https://github.com/pnpm/pnpm/releases/tag/v12.2.1
https://github.com/pnpm/pnpm/releases/tag/v12.3.0
https://github.com/pnpm/pnpm/releases/tag/v12.3.1
https://github.com/pnpm/pnpm/releases/tag/v12.3.2
https://github.com/pnpm/pnpm/releases/tag/v12.3.3
https://github.com/pnpm/pnpm/releases/tag/v12.3.4

pnpm 12 will be a rewrite in rust. Our current approach of getting the pnpm from npm will not work anymore, since the v12 tarball only includes an install script to fetch the platform-specific binaries. As such, I have written a new generic builder to compile the rust code instead.

Other relevant notes:
- There are other binaries provided by the rust code (there's a whole registry server afaict); I decided to just build the `pnpm` binary as that is probably what we are interested in
- The release on npm includes the `pn`, `pnpx`, and `pnx` "aliases", which I have created here as well
- ~~I haven't tested this yet~~ EDIT: tested by porting Immich to pnpm 12, which only required a hash change
- Tests take way too long to run. For reference, just the `buildPhase` takes about 20 min on my machine, and I left the `checkPhase` running for 1h30+ and it did not finish, even after filtering just by the cli package. It has gotten the OOM-killer to trigger multiple times (16GB). Feel free to attempt it, but I'd rather skip them for now.
- I removed some deprecated stuff on `passthru` given it's a new major version, but I can add it back if you think it's relevant

pinging @Scrumplex @gepbird since this is still a draft and I want to avoid future duplicate work

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/547612
base-commit: cc6342c5b147b8b9640268c5de141380fc07d8b4

From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openlist: remove fuse; 4.2.1 -> 4.2.2
Date: Sun, 31 May 2026 09:20:56 +0000
Message-ID: <526264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526264
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove fuse #526161
https://github.com/OpenListTeam/OpenList/blob/main/internal/fuse/fs.go#L10-L23
This is just a placeholder, so it's safe to just remove fuse from buidInputs.
```
func (fs *Fs) Init() {
	//TODO implement me
	panic("implement me")
}

func (fs *Fs) Destroy() {
	//TODO implement me
	panic("implement me")
}

func (fs *Fs) Statfs(path string, stat *fuse.Statfs_t) int {
	//TODO implement me
	panic("implement me")
}
```
- 4.2.1 -> 4.2.2
pnpm_11: https://github.com/OpenListTeam/OpenList-Frontend/blob/0a10a259ef70e023fab4faf938fc873755fbbe94/package.json#L10
mpegts.js: https://github.com/OpenListTeam/OpenList-Frontend/blob/0a10a259ef70e023fab4faf938fc873755fbbe94/package.json#L100
OpenList depends on a forked `mpegts.js` [git package](https://github.com/OpenListTeam/mpegts.js) whose source does not include the generated `dist/` so we have to build it first.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/526264
base-commit: 7fc393d1b46fa000d48ff14e8b6a3c9985f03af0

From: "techninja1008" <techninja1008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 07 Feb 2026 12:36:25 +0000
Message-ID: <487944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944
X-GitHub-Login: techninja1008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`packages.json` is used by a variety of downstream services for a variety of purposes. Some of those services such as FloxHub and NixHub use it to enable an experience where a user can easily install packages by version, irrespective of nixpkgs versioning. A common optimization is that these services will pre-evaluate some or all of the packages in their index, to enable direct fetching from `https://cache.nixos.org` rather than having to locally evaluate nixpkgs.

This change modifies `packages-info.nix` so that the stubbed `outputs` section of a package's info, which would previously look like this:
```json
{
  "debug": null,
  "out": null
}
```
Now looks like this:
```json
{
  "debug": {
    "aarch64-linux": "/nix/store/bzb0vriv1a1kaz9zv6lzv62zkcvvm88r-python3-3.13.11-debug",
    "x86_64-linux": "/nix/store/gvhg8py0jr9v83ysqb86rr2s1yidppca-python3-3.13.11-debug"
  },
  "out": {
    "aarch64-linux": "/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11",
    "x86_64-linux": "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11"
  }
}
```
`packages-info.nix` (and `make-tarball.nix`) now takes in `supportedSystems` which it uses to determine which systems to evaluate.

This increases the time and memory usage of `make-tarball`, however in my testing it remains below 5 minutes, which is almost certainly worth it for the downstream optimization. This might necessitate re-tagging it as `big-parallel` as in #229132.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/487944
base-commit: 06cdfd79b264465054e779b81a1d377dfe4e4be4

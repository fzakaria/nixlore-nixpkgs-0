From: "Dreaming-Codes" <Dreaming-Codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.dc_580: fix fabricmanager hash
Date: Thu, 03 Dec 2026 07:41:17 +0000
Message-ID: <596941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596941
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dc_580` pins the wrong `fabricmanagerSha256` for 580.196.07, so `linuxPackages.nvidiaPackages.dc_580.fabricmanager` fails with a hash mismatch. Every system with `hardware.nvidia.datacenter.enable = true` pulls it in, whether or not it runs fabric manager.

The new hash matches the sha256 that NVIDIA publishes for the archive in [`redistrib_580.196.07.json`](https://developer.download.nvidia.com/compute/nvidia-driver/redist/redistrib_580.196.07.json):

```json
"fabricmanager": {
	"linux-x86_64": {
		"relative_path": "fabricmanager/linux-x86_64/fabricmanager-linux-x86_64-580.196.07-archive.tar.xz",
		"sha256": "bcfa6086a6a7783e04a665393185558325725cb9917d2fec707c2e2efaf5ad04"
	}
}
```

NVIDIA's copy of the archive is dated 2026-10-08, before #577854 bumped `dc_580` to 580.196.07, so the old hash never matched. Hydra doesn't build `fabricmanager` because it is unfree, so the mismatch went unnoticed. #519867 reports the same failure for 580.159.03.

`release-26.11` ships the same version and hash, so this needs the `backport release-26.11` label.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596941
base-commit: 71665dcd2d84ebe76d6f29cacccca6ffbf197d95

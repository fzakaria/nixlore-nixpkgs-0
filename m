From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Sat, 29 Aug 2026 18:10:02 +0000
Message-ID: <557765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Zerobyte (https://github.com/nicotsx/zerobyte) - backup automation for self-hosters, built on top of restic. It provides a modern web interface to schedule, manage, and monitor encrypted backups across NFS, SMB, WebDAV, SFTP, and local storage.

This PR adds:

- Package (pkgs/by-name/ze/zerobyte): builds the bun monorepo from source (vite + nitro → .output), bundles the local backup agent, and wraps the binary with restic/rclone. Uses a fixed-output node_modules derivation with nix-update-script --subpackage node_modules for automated updates.
- NixOS module (services.zerobyte): systemd service with LoadCredential-based secret handling (appSecretFile, provisioningFile), configurable data dir, local agent support, and the mount tooling (cifs/davfs2/nfs/sshfs) needed for remote volume backends. Runs with CAP_SYS_ADMIN only where mounts require it.
- NixOS test: boots a VM, starts the service, and verifies the web UI responds.
- Release notes entry under New Modules.
Note: nixpkgs' shoutrrr is the old containrrr 0.8.0 while Zerobyte expects the nicholas-fedor fork ≥0.17, so shoutrrr is intentionally not in the default closure — users can add it via services.zerobyte.extraPackages once nixpkgs updates it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/557765
base-commit: 28ec1a80cd760e7f29b5046457cd2922eb01435d

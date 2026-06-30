From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/unifi: open for admin portal when openFirewall is on
Date: Tue, 30 Jun 2026 15:34:50 +0000
Message-ID: <537103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537103
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the unifi nixos module you quickly get confused because the admin ui portal is never opened. You would expect the port to the admin ui to be opened when you set `openFirewall = true`, but it's only when you inspect the module you realize that you have to manually open that port.

This change opens the admin ui port (`tcp/8443`) when `openFirewall = true`. This is very similar to the proposed fix in #285628, but that replaces port 8843 with 8443 instead. Both ports need to be open.

You might argue that opening the admin port is a security risk, but IMO when you use `openFirewall` the responsibility to secure the software shifts to the user, for example setting it into a management VLAN or creating ACLs for it etc.

This PR closes #285628.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537103
base-commit: eb54cf989ef3d457121f4d42340a65dd283bcabd

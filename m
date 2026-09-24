From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Thu, 24 Sep 2026 11:06:46 +0000
Message-ID: <566483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [UniFi Endpoint](https://ui.com/download/app/identity-desktop), Ubiquiti's official Linux client for UniFi Identity (VPN, WiFi auth, credential management), packaged from the upstream `.deb`, plus a NixOS module `programs.unifi-endpoint`.

The package alone isn't usable, so the module does the system integration the `.deb`'s maintainer scripts would otherwise do:

- **Bind mount at `/usr/lib/UniFi-Endpoint`.** The executables, the systemd user units and the polkit `exec.path` all hardcode this path. The per-user daemon also checks `/proc/<pid>/exe` of connecting clients and rejects anything not under it (`rejecting connection from unverified peer`), so a symlink into `/nix/store` doesn't work. The GUI connects but every VPN request fails. The mount is done by a oneshot service rather than `fileSystems`, because `switch-to-configuration` only remounts changed mount units and would keep the old package bound after an update.
- The socket-activated user daemon (`systemd.packages` + `sockets.target` wanted-by).
- Upstream's polkit rules, which let the active local session run the privileged helper without a prompt, as the `.deb` does.
- `networking.networkmanager.unmanaged` for the `ui-vpn` WireGuard interface the helper brings up with `wg-quick`.
- The `unifi-endpoint` group upstream uses to gate installing workspace CA certificates.

Binaries are self-contained single-file .NET apps. They are patched with `autoPatchelfHook`, not stripped (stripping corrupts the appended bundle), and libraries the runtime `dlopen`s (ICU, OpenSSL, X11, …) are added through `runtimeDependencies`. `passthru.updateScript` queries Ubiquiti's firmware API for the latest release, since the download URL contains a per-release UUID.

Known limitation: the SSL-inspection feature (installing a workspace CA) calls `update-ca-certificates`/`update-ca-trust`, which don't exist on NixOS. VPN and WiFi don't depend on it. Users can add the CA through `security.pki.certificateFiles` instead.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  Tested on my NixOS machine with GNOME and NetworkManager: the app launches, loads a UniFi Identity credential and connects the VPN.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

**AI disclosure:** the package, module, commits and this description were drafted with Claude Code (Claude Opus 5.5), as noted in each commit's `Assisted-by:` trailer. I reviewed the changes and tested them on my own machine.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566483
base-commit: 9ea0f380482b4273603af5975b9d91d084536876

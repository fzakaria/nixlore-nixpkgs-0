From: "domcyrus" <domcyrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/rustnet: init
Date: Thu, 07 May 2026 10:09:17 +0000
Message-ID: <517620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517620
X-GitHub-Login: domcyrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Follow-up to #445289 (which added the `rustnet` package). This adds a NixOS module so users get the equivalent of `setcap 'cap_net_raw,cap_bpf,cap_perfmon+eip'` automatically: enabling the module installs rustnet and configures a `security.wrappers` entry, allowing any user to run rustnet without sudo.

Direct `setcap` on the binary is not viable on NixOS because `/nix/store` is read-only, so the standard pattern is to wrap the binary via `security.wrappers`, the same approach used by `programs.mtr` and `programs.wireshark`.

Capabilities follow rustnet's documented minimum-privilege set:

* `cap_net_raw`: raw socket access for read-only, non-promiscuous packet capture.
* `cap_bpf`, `cap_perfmon`: load eBPF programs and attach kprobes for process tracking on Linux 5.8+.

`cap_net_admin` is intentionally not granted, since rustnet does not require promiscuous mode. rustnet itself drops the elevated capabilities after pcap and eBPF init via its built-in landlock sandbox.

Usage:
```nix
programs.rustnet.enable = true;
```
## Things done

* Built on platform:
  * [x] x86_64-linux
  * [x] aarch64-linux
* Tested, as applicable:
  * Confirmed `nix run nixpkgs#rustnet -- --version` and `--help` work on aarch64-linux (binary substituted from `cache.nixos.org`).
  * Confirmed the module evaluates against a minimal NixOS configuration: `nix-instantiate '<nixpkgs/nixos>' -A config.security.wrappers.rustnet --arg configuration '{ programs.rustnet.enable = true; ... }'` yields the expected wrapper with `capabilities = "cap_net_raw,cap_bpf,cap_perfmon+eip"` and `source = \${pkgs.rustnet}/bin/rustnet`.
* [x] `nix fmt` reports no changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517620
base-commit: 0620241eb2034447e9ff81c710ae987c2b5e6487

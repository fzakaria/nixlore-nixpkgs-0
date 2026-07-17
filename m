From: "dustins" <dustins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/technitium-dns-server: set WorkingDirectory on systemd service
Date: Fri, 17 Jul 2026 00:57:33 +0000
Message-ID: <542763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542763
X-GitHub-Login: dustins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently ran into an issue where Technitium was showing unusually high CPU usage despite essentially no query load (~0.24 qps). htop showed one thread in Technitium's thread pool rotating through high utilization with a lot of time spent in syscalls. Running `strace -c` for a few seconds on the process showed >600k `getdents64` and 2.8M `newfstatat` calls, which felt way out of proportion to what the server should be doing.

I checked which paths the offending file descriptors pointed at (`/proc/<tid>/fd/*`) and found they resolved to `/` and `/nix` — so whatever was doing the enumerating seems like it was walking from the filesystem root rather than Technitium's state/config directory.
The service definition doesn't set `WorkingDirectory`, so systemd defaults it to `/`. I added `WorkingDirectory = "%S/technitium-dns-server"` (matching the existing `StateDirectory`) to the service config, and CPU usage dropped to near-idle on every machine I tested this on.

Regardless of the exact mechanism, explicitly setting `WorkingDirectory` to the state directory seems like a correctness win — services probably shouldn't implicitly run with `/` as their working directory.

(Sonnet 5 used to proofread/cleanup my PR summary)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/542763
base-commit: 7a2a0c9750886f1794368cff0cff56796e67708f

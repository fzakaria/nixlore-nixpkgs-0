From: "souravsspace" <souravsspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nopass: init at 0.2.1
Date: Fri, 07 Aug 2026 20:07:16 +0000
Message-ID: <550299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550299
X-GitHub-Login: souravsspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nopass is a password manager that keeps each entry in its own age-encrypted
file under one directory. It is self-contained — the age implementation is a
Rust dependency, not an external binary — with gpg available as an optional
backend.

Homepage: https://github.com/souravsspace/nopass

Two commits: the maintainer entry, then the package.

Notes for reviewers:

- `nativeCheckInputs = [ git ]` and the `preCheck` HOME are load-bearing.
  The suite is hermetic (no network, temp dirs throughout) but the history
  and sync tests drive a real git, and every test wants a HOME away from the
  build user's.
- `withSecurityKey` is off by default, matching the crate's own default. The
  feature pulls in a C HID stack, and on Linux `udev`.
- `platforms = lib.platforms.unix`: the CLI uses unix sockets for its
  passphrase agent, `stty` for hidden prompts, and `/dev/shm` when present.

I am the upstream author. I have only built this on aarch64-darwin — a
Linux build and a `nixpkgs-review` run from someone with the hardware would
be welcome.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - the package's own test suite runs during the build (`doCheck`) — 162
    tests, all passing in the sandbox
  - `result/bin/nopass --version` and `--help` on aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550299
base-commit: 699dff80593b575eaf6a6c40e81a2475f4d89c22

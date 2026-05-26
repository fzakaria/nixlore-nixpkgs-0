From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] various: remove vsock CID based instructions
Date: Tue, 26 May 2026 02:58:29 +0000
Message-ID: <524287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524287
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the recent breaking change in https://github.com/NixOS/nixpkgs/pull/453305, we can't seem to use `vsock%3` or `vsock/3` i.e. vsock with CIDs anymore.
```console
# run a nixos test vm with driverInteractive
# I ran nix run -f . nixosTests.goupile.driverInteractive
$ ssh -o User=root vsock%3
Failed to connect to vsock:3:22: No such device
mm_receive_fd: recvmsg: expected received 1 got 0
proxy dialer did not pass back a connection
$ ssh -o User=root vsock-mux//run/user/1000/tmpxwdu9bxx/machine_host.socket
Warning: Permanently added 'vsock-mux//run/user/1000/tmpxwdu9bxx/machine_host.socket' (ED25519) to the list of known hosts.

[root@machine:~]#
logout
Connection to vsock-mux//run/user/1000/tmpxwdu9bxx/machine_host.socket closed.
```
If this was intentional, this pr removes the outdated references to comments which still suggest using it with CID.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core"
        functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in
      `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and
      other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/524287
base-commit: 07c38d21e9ea6a3ae3fe0092d9974a00ee6d466a

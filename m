From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-container: use `machinectl shell` and `systemd-run`
Date: Fri, 13 Mar 2026 14:51:21 +0000
Message-ID: <499574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499574
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This switches the `nixos-container` Perl script to use the `machinectl` and `systemd-run` programs for entering into a root-shell on the container, or executing a command in the container respectively.

The previous approach using `nsenter` causes issues with stuck state in the `systemd-machined` daemon, as this creates processes in the container's namespace but that are outside of the container's scope. This can then prevent a container from being restarted, as it is being prevented from re-registering with machined until the respective orphaned `nsenter` processes are manually terminated.

Using `machinectl shell` for getting a root shell, and `systemd-run --wait` for executing commands within the container does not suffer from these issues. For instance, when a long running command gets interrupted by a container restart, a `systemd-run` backed `nixos-container run` will exit with the following error (albeit with an exit status of 0; regular process exit statuses will be forwarded to the `nixos-container run` invocation):

    $ sudo nixos-container run <name> -- sleep 300
    Bus call failed due to connection problems. Trying to reconnect...
    Failed to re-add reference to unit: Transport endpoint is not connected

    (Process exits with status 0)

Similarly, a root-shell opened using `machinectl shell` will simply terminate:

    $ sudo nixos-container root-login <name>

    [root@<name>:~]#

    (Process exits with status 0)

This seems strictly better than the prior approach and would resolve the issues reported in [1].

[1]: https://github.com/NixOS/nixpkgs/issues/43652

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499574
base-commit: f40f639e57a355897cfd59e927b0a697ba280262

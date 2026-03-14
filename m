From: "emilyalbini" <emilyalbini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild-ng: add support for `ssh-ng://`
Date: Sat, 14 Mar 2026 13:01:10 +0000
Message-ID: <499820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499820
X-GitHub-Login: emilyalbini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been playing around with using `nixos-rebuild-ng --build-host= --target-host=` to manage the configuration of a remote server. Unfortunately the server is on the other side of the world (with significant latency). Applying the configuration worked fine as long as I was just tweaking the settings, but as soon as I updated the pinned nixpkgs `nix-copy-closure` would keep churning for tens of minutes checking the presence of 2800 derivations on the remote server at a pace of a derivation every few seconds.

I looked around for possible solutions, and saw that there was an [experimental SSH store](https://nix.dev/manual/nix/2.24/store/types/experimental-ssh-store). I tried using it, with little success:
```
$ nixos-rebuild switch --sudo \
    --build-host=ssh-ng://user@server --target-host=ssh-ng://user@server \
    --use-substitutes --flake=.#server
[...]
error: invalid URL authority: 'ssh-ng//user@server': leftover
Command 'nix-copy-closure -s --to ssh-ng://user@server /nix/store/[...].drv' returned non-zero exit status 1.
```
After digging into this a bit more, it seems like `ssh-ng` is only supported with `nix copy`, not with `nix-copy-closure`, but even if I coerced `nixos-rebuild-ng` to use `nix copy` that wouldn't have worked, since it forces the `ssh://` store type.

This PR adds support for using `ssh-ng`. It tries to maintain the existing behavior as much as possible, and only when it detects a `ssh-ng` remote it forces the use of `nix copy` with the right store type. I used it to deploy to my server, and the `nix copy` took just a few seconds (rather than the infinite amount it took before).

This is my first contribution to `nixos-rebuild-ng`, so I'm not sure if the approach I took to fix this is the correct one. I'm happy to rework the PR however you all prefer! Also, I'm not sure why there is still the fallback to `nix-copy-closure`, but I'm probably missing something.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499820
base-commit: be1fbfb7e1e03e9cb2809af3c895f44652aede08

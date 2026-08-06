From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/redmine: remove `preStart`, replace imperative dir setup with bindmounts
Date: Thu, 06 Aug 2026 17:55:16 +0000
Message-ID: <549944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549944
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR replaces the `preStart` script with various other systemd mechanisms.

Most of the directory setup has been offloaded to the `RuntimeDirectory` directive, and the linking between `cfg.stateDirectory` and `/run` is done through a series of bindmounts. This is particularly neat for `${cfg.stateDirectory}/config`, because it removes the need for deleting and recopying the same files over and over.

Lucky situtation with the `generate_secret_token` task - after following a chain of abstractions through rake's [`FileCreationTask`](https://github.com/ruby/rake/blob/master/lib/rake/file_creation_task.rb) I found that the task not only checks whether the file exists or not, but [uses `stat` under the hood](https://ruby-doc.org/core-2.2.0/File.html#exist-3F-method) which considers the file nonexistent when met with a dangling symlink. So `generate_secret_token` will create the `secret_token.rb` file at the location pointed to by the symlink if not present (i.e. `{cfg.stateDir}/config/initializers/secret_token.rb`). We can get rid of all shell branching around the tool and just call it unconditionally.

All NixOS tests run successfully, and I did some interactive testing through a NixOS VM just to verify that it behaves sane in the browser too.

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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549944
base-commit: 8639277670af52d3b5fd352697fe34e8e73d77f8

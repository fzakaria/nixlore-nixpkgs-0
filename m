From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git: support building from source repositories
Date: Tue, 06 Oct 2026 08:55:58 +0000
Message-ID: <570813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~The release tarball that Nixpkgs uses to build Git includes a pre-generated `configure` file which isn't committed to the Git source code repositories themselves.  Passing the path to `curl-config` using a configure flag only works when that pre-generated configure file already exists.~

~Instead of setting the path to `curl-config` with a slightly obscure `configure` flag, include it in nativeBuildInputs so it gets picked up both by Nixpkgs' builds using release tarballs, and also in circumstances where `src` refers a source that doesn't include the pre-generated configure file.  This allows downstream users to override the Nixpkgs git package to reference, say, the tip of upstream Git's "next" branch.~

~This commit is cherry-picked from an unmerged commit that was originally included in #567961.~

Repurposed this PR to provide a different solution to the same underlying problem.

The release tarball that Nixpkgs uses to build Git includes a pre-generated `configure` file which isn't committed to the Git source code repositories themselves. Building from a source that doesn't include that file fails, in particular because it can't find the appropriate `curl-config` executable.

Resolve this by (re)building the `configure` file so the configure phase can find `curl-config` appropriately. This allows downstream users to override the Nixpkgs git package to reference, say, the tip of upstream Git's "next" branch.

Additionally, while we're looking at this, rejig handling of the `version` attribute to get it from `finalAttrs` rather than having it defined in a `let` block outside the package definition itself.

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570813
base-commit: 3fddc4c58f8a0995ad5f066a4ca11618f6f542e5

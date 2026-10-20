From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] generateShellCompletions: init hook
Date: Tue, 20 Oct 2026 17:51:30 +0000
Message-ID: <576489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576489
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `generateShellCompletions`, a hook that replaces the guarded `installShellCompletion --bash <($out/bin/foo completion bash) ...` block copied into about 630 packages.  The copies break silently: 66 lack the cross guard, two have it reversed, and three install completions under names that bash and fish never load.
```nix
nativeBuildInputs = [ generateShellCompletions ];
generateShellCompletionsArgs = [ "completion" "{shell}" ];
```
- The can-execute check lives in the hook, so cross builds skip generation without a per-package guard.
- The build fails if the hook is not in `nativeBuildInputs`, if the program fails or prints nothing, if `--cmd` is not an executable in `$outputBin/bin`, or if the hook is added but never runs.
- Packages with several programs call the `generateShellCompletions` function instead of setting the attributes.
- There is no emulator or `buildPackages` fallback, so #422712 stays separate.

Converts gokrazy, which now cross-compiles, and tmux-sessionizer as examples, with unchanged completions.  See #308283.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576489
base-commit: 536176e3342eb046e2bac54607f24fdd244574f2

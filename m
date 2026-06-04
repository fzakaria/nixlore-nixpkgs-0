From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] factor: deploy script reports its path (fixes 0.101 compat) + setting 0.101 as the default
Date: Thu, 04 Jun 2026 12:19:26 +0000
Message-ID: <527945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527945
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First attempt was bad #522173 not fully understanding the problem, letting an LLM take the wheel too much & being gaslit into thinking the problem was fundamentally deeper than it needed to be—despite pointing out that the changes seemed to go beyond what is needed—so I started over, mostly on my own. The embedded image was marginally tidier with one less file, but didn’t meaningfully save space or time & had other unforeseen issues with `resources`. So to get something more to the point:

---

Provocation: 0.101 is the default `factor-lang`, but not the default Factor package set. I needed 0.101 vocabularies & my environment showed I was using, but was surprised to see the 0.100 vocabularies being unexpectedly referenced instead. Just swapping from 0.100 to 0.101 led to failed builds.

What caused the builds to suddenly fail on the version upgrade was something fairly benign: 0.101 introduced a `.out` extension to non-macOS deployments. While I don’t think the Factor setup is slated to have Darwin support, Nix is still supporting versions 0.99 & 0.100 so a more generic fix needs to exist instead of hardcoding a new path. The deployment already knows of its own path, so I modified the script a bit to print that path  to a file so that we can read that path for the rest of the build (versus switch-case on version+OS or handling shell globs). With the path in hand (& existence asserted), the build can continue working as before.

However, there was a permissions issue in the way that Factor copies files & then tries to copy ownership/permissions over from the original file that cause a failure since the Nix sandbox doesn’t allow the system call to `chmod` in the manner Factor uses. `copy-file` is modified to *skip* the set permissions phase in our deploy script since the sandbox already has the permissions it needs just fine. & AFAICT, this never worked properly; no one was testing copying over resources thru Factor, but 0.101 copies over icons now.

With the builds working, the default version could be bumped from 0.100 to 0.101, matching the stable version.

Additionally:

* `hello.factor` basic application was added to assert applications & CLI args work as a test
* readability tweaks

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

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527945
base-commit: 0405f43b83894ec3ff8eaba8eadea8a061099990

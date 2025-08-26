From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 18:01:36 +0000
Message-ID: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates that affect the NixOS test driver, such as to various Python packages or the kernel, cause rebuilds of expensive Hydra jobs that don’t show up in the CI rebuild labels. The kernel update workflow currently involves an awkward batching process where kernel‐related PRs are manually merged into `master` in tandem.

Both of these often result in PRs that rebuild all NixOS tests being merged into `master` accidentally. I talked with @Ma27 about setting up an updates branch for this, which seems like a good idea, but wouldn’t solve the CI labelling issue. @mweinelt had previously suggested a `passthru`/`meta` marker for packages that rebuild all NixOS tests, but that would require manual maintenance of that list.

Evaluating all the tests on every PR would be too expensive. Instead, how about we designate one minimal test as an exemplar, evaluate that, and have CI assign a new red 10.rebuild-all-nixos-tests label to PRs that rebuild it? The description of that label would explain that PRs that would otherwise target `master` should go to the update branch to batch these kernel/test driver updates. `simple.nix` would almost be perfect, but includes the minimal profile, which would fail to flag changes to packages removed by that profile; perhaps we could just remove that import. (Though it’s possible that everything the minimal profile removes has to go to `staging` anyway.)

A nice piece of future work would be for CI to build that test when it changes, like it does for the manuals. That would catch PRs that have gone through `nixpkgs-review` but break the test driver, which has happened several times in the past.

For a branch name, how about `staging-nixos`, as we are batching PRs because they either rebuild ~every NixOS system (and therefore ~every test), or rebuild the testing machinery we use for NixOS (and therefore ~every test)? The obvious choice is `kernel-updates`, but I think it’s even more confusing why e.g. a Python linter would have to go to `kernel-updates`. I believe @alyssais suggested `rebuilds-all-nixos-tests`, but that’s a bit of a mouthful for a branch name IMO.

cc @NixOS/nixpkgs-ci @NixOS/linux-kernel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437208

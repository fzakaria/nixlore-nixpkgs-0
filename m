From: "DanConwayDev" <DanConwayDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] ngit-grasp: init at 3.1.1; ngit: init at 3.1.0
Date: Fri, 18 Sep 2026 15:07:42 +0000
Message-ID: <564621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564621
X-GitHub-Login: DanConwayDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds ngit 3.1.0, a Git collaboration tool, and ngit-grasp 3.1.1, a distributed Git hosting service. See [ngit.dev](https://ngit.dev) for project details.

Unix builds provide the runtime Git/SSH dependencies and run the applicable full test suites. Ngit uses system libgit2, libssh2 and OpenSSL. Windows ngit is configured for cross-compilation with checks disabled; users provide Git >= 2.32 and S>

The previous Grasp backports are included in the released source. Grasp now includes one test-only portability patch that observes subprocess reaping without relying on Linux's `/proc` filesystem. Ngit needs no source patches.

## Things done

- [x] Both packages passed [nixpkgs-review](https://github.com/DanConwayDev/nixpkgs-review-gha/actions/runs/43923585635) on x86_64 Linux and aarch64 Linux at PR revision `5374ac3a0712fa`.
- [ ] Built both updated packages on aarch64 Darwin (relaxed sandbox); awaiting runner availability.
- [ ] Cross-compiled ngit 3.1.0 for UCRT64.
- [x] Checked ngit and git-remote-nostr versions during the x86_64 Linux package build.
- [ ] Rechecked propagated Git availability and Git remote-helper discovery for the updated packages.
- [x] Checked Nix formatting, source/Cargo hashes, native/cross evaluation and nixpkgs-vet.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md] and [maintainers/README.md].
- [x] Follows the [automation/AI policy].

The tests run during package builds; neither package defines `passthru.tests`. Windows runtime and BSD execution have not been tested.

The previous aarch64 Darwin build failed because a Grasp test assumed `/proc` existed. The portability patch addresses that assumption, but its Darwin validation remains pending: subsequent jobs could not acquire a hosted runner. The latest re>

AI assistance: package development used Codex (GPT-5), with follow-up review, packaging and test fixes assisted by Codex (GPT-6), also attributed in the commits.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564621
base-commit: 6aba04d0e9e59c4435412f212b1be2d996c03d34

From: "Mutasem-mk4" <Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-secret-bridge: init at 0.1.0
Date: Thu, 14 May 2026 00:17:57 +0000
Message-ID: <519627.c4446225125@nixpkgs.nixlore.dev>
In-Reply-To: <519627@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627#issuecomment-4446225125
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review and for summarizing the remaining concern.

I agree that this is the main question for a committer now. My intent with this PR is to keep the nixpkgs addition deliberately narrow: only the standalone CLI package plus a NixOS smoke test, not the higher-level module integration. The module remains upstream while the project matures.

For context on maturity and maintenance:

- The tool targets a specific NixOS deployment gap: handing an encrypted LUKS/bootstrap secret to `disko`/installer workflows without putting plaintext in the Nix store.
- Upstream now has CI for `cargo fmt`, `clippy -D warnings`, locked tests, `cargo-deny`, dependency update tracking, and `nix flake check`.
- The upstream VM integration tests cover age and SOPS backends with tmpfs handoff and LUKS/disko usage.
- The security model and limitations are documented upstream, including the current unsupported key-source surface.
- I am committing to maintaining the package in nixpkgs and keeping the module upstream until it has more usage and review.

I understand if a committer decides this should incubate in NUR first. My preference is to keep this PR open for a committer decision because the nixpkgs surface is small, tested, and useful independently of the upstream module.

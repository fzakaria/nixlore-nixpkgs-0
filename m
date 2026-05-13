From: "Mutasem-mk4" <Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-secret-bridge: init at 0.1.0
Date: Wed, 13 May 2026 09:34:03 +0000
Message-ID: <519627.c4439479579@nixpkgs.nixlore.dev>
In-Reply-To: <519627@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627#issuecomment-4439479579
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

I addressed the two concrete packaging comments:

- Removed the copied `Cargo.lock` and now use the upstream lockfile from the fetched source.
- Removed the release notes entry.

On the inclusion-scope concern: I understand the hesitation. The project is intentionally small, but it targets a concrete NixOS installer workflow gap: making a standalone CLI available for bootstrap secret handling around nixos-anywhere/disko-style deployments, while keeping the higher-level NixOS module out of nixpkgs for now. I am happy to keep the nixpkgs submission limited to the CLI package and continue maintaining the module in the upstream flake. If maintainers still feel this should incubate in NUR first, I can accept that direction, but I would prefer to keep the package PR open for review because the package is low-surface-area, version-tagged, tested, and does not introduce module integration risk.

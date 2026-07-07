From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: improve overriding
Date: Tue, 07 Jul 2026 05:44:38 +0000
Message-ID: <538272.c4900564780@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272#issuecomment-4900564780
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building separately with nixpkgs-review-gha's GitHub Action aarch64-darwin builder, the following packages built successfully at the tip of this feature brarch (Nixpkgs 9144c6c4fb4491ca7192c88c355ca0f604fc4114 ):
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured

`tests.pnpm.pnpm_11_v3` failed because `tests.pnpm.pnpm_11_v3.pnpmPackages` failed. Stilll, as it fail since commit 64b3573c7d81da1f2f8565b2071cfab1815dad8d, which merely passed "pname, version and hash to vendorStaging" and changed FOD `drvPath`, it was likely just "failed during rebuilds".

As `tests.pnpm.pnpm_11_v3` is already failing to build on Hydra's Nixpkgs unstable jobset, it is not a regression of this PR.

Considering that the direct cause of `tests.pnpm.pnpm_11_v3` build failure is the builder being `Killed: 9`, it probably affects the build of the two other tests by occupying their build resources.
The repetitive `(node:28005) Warning: File descriptor 45 opened in unmanaged mode twice` and `(node:28005) Warning: File descriptor 45 closed but not opened in unmanaged mode` might also suggest some sort of race condition.

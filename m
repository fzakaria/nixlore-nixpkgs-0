From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] teams/nix: clarify relation to Nix team
Date: Sat, 10 Jan 2026 22:01:09 +0000
Message-ID: <478834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478834
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The @NixOS/nixpkgs-core team has recently reviewed Nixpkgs teams, and decided that teams should be organized internally around specific topics of maintenance, rather than having membership gated by external criteria. This means having maintainer responsibility and authority decided by consensus of existing maintainers and team members in an area of interest, rather than being granted or revoked based on employment, membership in an external organization, or role in another FOSS project. The reasoning is given in the full statement at https://github.com/NixOS/org/issues/220#issuecomment-3678147410.

We are now triaging teams to make sure they’re in line with this model and working with their members to find the best way forward for each case. This is being tracked at #478780.

This team was flagged as apparently having external membership criteria. In this case, `lib.teams.nix` has historically been the maintainers of the Nix package in Nixpkgs rather than members of the @NixOS/nix-team, and the comment equating it with @NixOS/nix-team was only added in 2681649b3e74cb835148b280a4ecc3c8b27e1d25 in March 2025.

The maintainers of the Nixpkgs Nix packaging are not identical to the @NixOS/nix-team members even now: @roberth has left the @NixOS/nix-team but is currently listed in `lib.teams.nix`, @Radvendii and @xokdvium are part of the @NixOS/nix-team but not listed in `lib.teams.nix`, and @Artturin, @philiptaron, and @lovesegfault are additional maintainers listed in the Nix packaging itself.

Therefore, this PR moves the additional maintainers for the Nix package into the Nixpkgs team, removes the comment, and clarifies the scope. If the `lib.teams.nix` naming is considered too ambiguous, we could potentially rename it to e.g. `lib.teams.nix-packaging`, although this divergence was already the case historically until earlier this year.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478834
base-commit: ddeb3e2129f495916b9b1599023c4bc73b143059

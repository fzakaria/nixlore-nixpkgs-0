From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: auto add '8.has: package (new)' and '8.has: package (update)' labels
Date: Thu, 22 Jan 2026 00:00:54 +0000
Message-ID: <482478.rc2714778211@nixpkgs.nixlore.dev>
In-Reply-To: <482478.patch.bf5645a0edff@nixpkgs.nixlore.dev>
References: <482478@nixpkgs.nixlore.dev> <482478.patch.bf5645a0edff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482478#discussion_r2714778211
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -304,9 +321,35 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +        newPackagePattern.test(msg),
> +      )
> +      evalLabels['8.has: package (new)'] =
> +        hasNewPackages && commitsIndicateNewPackage
> +
> +      // Label package update PRs: "packagename: X.Y.Z -> A.B.C"
> +      // Matches versions like: 1.2.3, 0-unstable-2024-01-15, 1.3rc1, alpha, unstable
> +      const updatePackagePattern = /: [\w.-]+ -> [\w.-]+/

This matches, e.g., [`nixos/ncps: types.str -> types.path`](https://github.com/NixOS/nixpkgs/commit/de1b9a1308c8716ac13de04c4769a1f3916af177). It's a bit more common than the other one (about 35 last year).

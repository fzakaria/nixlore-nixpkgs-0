From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: auto add '8.has: package (new)' and '8.has: package (update)' labels
Date: Fri, 23 Jan 2026 23:10:50 +0000
Message-ID: <482478.rc2723146712@nixpkgs.nixlore.dev>
In-Reply-To: <482478.rc2714778211@nixpkgs.nixlore.dev>
References: <482478@nixpkgs.nixlore.dev> <482478.rc2714778211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482478#discussion_r2723146712
X-GitHub-Login: qweered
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

fixed regex, added support for "→"

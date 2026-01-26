From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/bot: only look at commit subject when deciding if a package is new/updated; refine regex
Date: Mon, 26 Jan 2026 01:22:15 +0000
Message-ID: <483759.rc2726111863@nixpkgs.nixlore.dev>
In-Reply-To: <483759.patch.31876b4580ea@nixpkgs.nixlore.dev>
References: <483759@nixpkgs.nixlore.dev> <483759.patch.31876b4580ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483759#discussion_r2726111863
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -347,8 +349,9 @@ module.exports = async ({ github, context, core, dry }) => {
>        // Label package update PRs: "packagename: X.Y.Z -> A.B.C"
>        // Matches versions like: 1.2.3, 0-unstable-2024-01-15, 1.3rc1, alpha, unstable
>        // Exclude NixOS module commits like "nixos/ncps: types.str -> types.path"
> -      const updatePackagePattern = /(?<!nixos\/\S+): [\w.-]+ (->|→) [\w.-]+/
> -      const commitsIndicateUpdate = commitMessages.some((msg) =>
> +      const updatePackagePattern =
> +        /^(?<!nixos\/)\S+: [\w.-]*\d[\w.-]* (->|→) [\w.-]*\d[\w.-]*$/

eventially we want to do checks based on actully changed attrs of packages, but for now its good enough

From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {workflows/lint,ci/github-script}: lint commit messages
Date: Sat, 13 Dec 2025 21:24:52 +0000
Message-ID: <470523.rc2616537841@nixpkgs.nixlore.dev>
In-Reply-To: <470523.rc2616531628@nixpkgs.nixlore.dev>
References: <470523@nixpkgs.nixlore.dev> <470523.rc2616531628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470523#discussion_r2616537841
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -0,0 +1,92 @@
> [...]
> +  if (failures.size !== 0) {
> +    core.error(
> +      'Please review the guidelines at ' +
> +        'https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions, ' +
> +        'as well as the applicable area-specific guidelines linked there.',
> +    )
> +    core.setFailed(
> +      'Committers: merging is discouraged, but would not break the base branch.',

I'm not opposed to this, but if we do so, for consistency we should also change nixpkgs-vet (from whom I stole this wording) accordingly (e.g. https://github.com/NixOS/nixpkgs-vet/blob/186a3bdd52a2693ae246937e065dca4fa950ab2e/tests/move-to-non-by-name/expected#L13).

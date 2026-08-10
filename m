From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Mon, 10 Aug 2026 21:22:49 +0000
Message-ID: <550500.rc3753485265@nixpkgs.nixlore.dev>
In-Reply-To: <550500.rc3748888440@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev> <550500.rc3748888440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#discussion_r3753485265
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch.ts b/ci/github-script/check-target-branch.ts
> @@ -0,0 +1,231 @@
> [...]
> +const { classify, split } = require('../supportedBranches.js')
> +const { readFile } = require('node:fs/promises')
> +const { postReview, dismissReviews } = require('./reviews.js')
> +
> +const reviewKey = 'check-target-branch'
> +
> +type ChangedPaths = {
> +	attrdiff: {

`treefmt` enforces it; no other reason.

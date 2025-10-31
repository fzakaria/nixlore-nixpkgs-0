From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: set maintainer labels from latest maintainer map
Date: Fri, 31 Oct 2025 23:21:36 +0000
Message-ID: <457243.rc2482945877@nixpkgs.nixlore.dev>
In-Reply-To: <457243.rc2482902400@nixpkgs.nixlore.dev>
References: <457243@nixpkgs.nixlore.dev> <457243.rc2482902400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457243#discussion_r2482945877
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -177,21 +261,44 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +      try {
> +        packages = JSON.parse(
> +          await readFile(`${pull_number}/packages.json`, 'utf-8'),
> +        )
> +      } catch (e) {
> +        if (e.code !== 'ENOENT') throw e
> +        // TODO: Remove this fallback code once all old artifacts without packages.json
> +        // have expired. This should be the case in ~ February 2026.

Even in February 2026, there is an edge-case that could still *create* those old artifacts without packages.json: Re-opening an old PR from before we introduce this change now, having this PR conflicted, but not pushing to it.

This has happened once with the same artifact - we used to return the maintainers.json file as an array, I think - now it is an object. When we removed the fallback code, this happened: https://github.com/NixOS/nixpkgs/pull/416089#issuecomment-3407938421 - note the odd 0, 1, 2 labels. Array indexes. This would resolved itself once the merge conflict is resolved, which should *normally* happen quite quickly after re-opening a PR. Not sure why nobody bothers to do so in this case.

I consider these edge enough to not worry about them, otherwise we'd have to keep the fallback stuff in forever.

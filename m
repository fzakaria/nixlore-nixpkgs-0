From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 20:22:17 +0000
Message-ID: <489040.rc2790100986@nixpkgs.nixlore.dev>
In-Reply-To: <489040.rc2789935629@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev> <489040.rc2789935629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#discussion_r2790100986
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
> @@ -35,13 +37,31 @@ const fixupYarnLock = async (lockContents, verbose) => {
> [...]
>    if (verbose) console.log('Done')
>  
> -  return fixedData
> +  return { fixedData, hasGitDeps }
> +}
> +
> +const fixupPackageJson = async (pkgJsonPath, hasGitDeps, verbose) => {
> +  if (!hasGitDeps || !fs.existsSync(pkgJsonPath)) return

Yes, otherwise we're fixing disparate entries that weren't touched in `yarn.lock`. But I just pushed a different approach that tracks which specific keys were updated.

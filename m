From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 19:50:53 +0000
Message-ID: <489040.rc2789935629@nixpkgs.nixlore.dev>
In-Reply-To: <489040.patch.e0cccf48ac61@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev> <489040.patch.e0cccf48ac61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#discussion_r2789935629
X-GitHub-Login: doronbehar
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

How exactly did you conclude that you have to condition this on the existence of Git dependencies in `yarn.lock`? Was it needed in `seshat-node`? Maybe you could share more details from there? I'm surprised the `package.json` of it includes Git deps and that in the `yarn.lock` of it they are not specified with `git+` or `@git`...

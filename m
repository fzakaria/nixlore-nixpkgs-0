From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 15:49:07 +0000
Message-ID: <489040.rc2788768230@nixpkgs.nixlore.dev>
In-Reply-To: <489040.patch.e0cccf48ac61@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev> <489040.patch.e0cccf48ac61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#discussion_r2788768230
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
> @@ -78,6 +79,27 @@ const main = async () => {
>  
>    const fixedData = await fixupYarnLock(lockContents, verbose)
>    await fs.promises.writeFile(lockFile || 'yarn.lock', lockfile.stringify(fixedData))
> +
> +  // Apply the same .git suffix and git+ prefix rewriting to package.json so
> +  // dependency URLs stay in sync with the rewritten lockfile keys

```suggestion
  // Apply a `.git` suffix and `git+` prefix substitution to package.json as
  // done for `fixupYarnLock` above, so that dependency URLs stay in sync
  // with the rewritten lockfile keys
```

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Wed, 11 Feb 2026 00:01:20 +0000
Message-ID: <489040.rc2790841601@nixpkgs.nixlore.dev>
In-Reply-To: <489040.patch.e0cccf48ac61@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev> <489040.patch.e0cccf48ac61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#discussion_r2790841601
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
> @@ -33,15 +35,58 @@ const fixupYarnLock = async (lockContents, verbose) => {
> [...]
> +      // dependency as a regular tarball resolved from the offline cache.
>        let fixedDep = dep.replace(/@git\+/, '@').replace(/\.git(#|$)/, '$1')
> -      return [fixedDep, pkg]
> +      if (fixedDep !== dep) {
> +        // Record the version URL rewrite so we can apply it to internal refs and package.json
> +        const oldVersion = dep.match(/^@?[^@]+@(.+)$/)[1]
> +        const newVersion = fixedDep.match(/^@?[^@]+@(.+)$/)[1]
> +        urlRewrites.set(oldVersion, newVersion)

It doesn't feel right that this is a map between old versions and new versions. In principal two different Git dependencies could get have the same old version string and hence step on each other? Maybe the full `dep` string should be used as a key? Also, could you explain a bit these regular expressions?

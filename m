From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Wed, 11 Feb 2026 10:20:55 +0000
Message-ID: <489040.rc2792471904@nixpkgs.nixlore.dev>
In-Reply-To: <489040.rc2790848407@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev> <489040.rc2790848407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#discussion_r2792471904
X-GitHub-Login: andresilva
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

This doesn't work cleanly because we're inside a `.map()` over lockfile entries when we discover git deps. We'd have to read/parse `package.json` multiple times, and the internal lockfile refs pass below also needs all keys collected first.

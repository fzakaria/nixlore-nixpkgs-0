From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Wed, 11 Feb 2026 16:46:51 +0000
Message-ID: <489040.rc2794355695@nixpkgs.nixlore.dev>
In-Reply-To: <489040.rc2790848407@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev> <489040.rc2790848407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#discussion_r2794355695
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

> You could read the package.json file contents before that loop, and write it afterwards.

True, but we'd still need the map anyway to handle fixing of internal lockfile refs.

> What are the internal lockfile refs exactly?

An internal lockfile ref is when one lockfile entry lists a git dependency in its own dependencies field. For example in https://github.com/codefresh-io/cli/blob/8c8042f189dea4ef775aed9d82024c95a199451d/yarn.lock#L2718, `codefresh-sdk` lists:

```
firebase "git+https://github.com/codefresh-io/firebase.git#80b2ed883ff281cd67b53bd0f6a0bbd6f330fed5"
```

Yarn uses that string to construct a lookup key for the https://github.com/codefresh-io/cli/blob/8c8042f189dea4ef775aed9d82024c95a199451d/yarn.lock#L3741. If the top-level key was rewritten but this reference wasn't, yarn can't find the entry and falls back to the git resolver.

In our code, the first pass (the `.map()`) rewrites top-level entry keys. The second pass rewrites internal refs (`dependencies`/`optionalDependencies` inside each entry) to match. `fixupPackageJson` does the same for `package.json`, which is the third place these version URLs appear.

From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Wed, 11 Feb 2026 10:22:43 +0000
Message-ID: <489040.rc2792479399@nixpkgs.nixlore.dev>
In-Reply-To: <489040.rc2790841601@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev> <489040.rc2790841601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#discussion_r2792479399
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

The version strings are full URLs like `git+https://github.com/foo/bar.git#abc`. Two different packages could only have the same version string if they point to the exact same URL, in which case the rewrite is identical, so the map would just overwrite with the same value.

Using the full dep string as key wouldn't work because the consumers of the map (internal lockfile refs and `package.json`) only have the version URL, not the full `name@version` key. For example, an internal ref is `"firebase": "git+https://github.com/codefresh-io/firebase.git#def"`, we need to look up by that value.

The version URL appears in three places:

- Lockfile entry key:

```json
  "@electron/node-gyp@git+https://github.com/electron/node-gyp.git#abc":
    resolved "..."
```

- Internal dependency reference (inside another lockfile entry):

```json
  "some-package@1.0.0":
    dependencies:
      "@electron/node-gyp" "git+https://github.com/electron/node-gyp.git#abc"
```

- package.json:

```json
  "dependencies": {
    "@electron/node-gyp": "git+https://github.com/electron/node-gyp.git#abc"
  }
```

All three contain the version URL `git+https://github.com/electron/node-gyp.git#abc`. The map is keyed by that string so it can be looked up from any of these contexts.

As for the regexes:
- `/^@?[^@]+@(.+)$/` - extracts the version URL from a dep key. `@?[^@]+` matches the package name (with optional scope prefix), `@` is the name/version separator, `(.+)` captures the version: `@electron/node-gyp@git+https://github.com/electron/node-gyp.git#abc` captures `git+https://github.com/electron/node-gyp.git#abc`.
- `/@git\+/ -> @` - strips git+ after the name/version separator: `foo@git+https://... -> foo@https://...`
- `/\.git(#|$)/ -> $1` - strips .git before a # fragment or end of string: `repo.git#hash -> repo#hash`

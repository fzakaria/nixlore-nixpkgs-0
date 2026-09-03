From: "joaquingatica" <joaquingatica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Thu, 03 Sep 2026 18:17:22 +0000
Message-ID: <528117.rc3927403081@nixpkgs.nixlore.dev>
In-Reply-To: <528117.rc3817147568@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev> <528117.rc3817147568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117#discussion_r3927403081
X-GitHub-Login: joaquingatica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gulp-cli/package.nix b/pkgs/by-name/gu/gulp-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  inherit pname version src;
> +
> +  __structuredAttrs = true;
> +
> +  postPatch = ''
> +    cp ${patchedPackageJSON} package.json
> +    # Upstream source does not include a package-lock.json, so it was regenerated

Thank you for the feedback. I've gone ahead and left a PR with the contribution to upstream directly: https://github.com/gulpjs/gulp-cli/pull/277. Hopefully it gets some traction!

There are three facts that lead me to think it may not be merged though:
- The lockfile was intentionally excluded and not intended for the repository, even though done a while ago (see https://github.com/gulpjs/gulp-cli/commit/ad55dc2ee4ca6c0a788317ec0e1e52304259e10d)
- Though still maintained, the `gulp-cli` itself is not usually receiving new updates or features apart from fixes to keep it up to date in general
- The Gulp CLI is intentionally very backwards compatible with Node versions, all the way to Node v10, and lockfiles are not easily compatible with all versions at once (in my contribution I suggested v2 which is the closest)

Given the above, would you think waiting for the upstream addition of the lockfile to be a blocker for including this package in `nixpkgs`? Or would it be possible to initially merge it with the provided lockfile in this PR, and update in the future if upstream is improved?

Since we're using the latest Node here, we don't need the backwards compatibility, and just a v3 lockfile is enough.

In any case, thank you very much for the time and attention to this PR!

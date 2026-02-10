From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 16:12:04 +0000
Message-ID: <489040.rc2788903479@nixpkgs.nixlore.dev>
In-Reply-To: <489040.rc2788756782@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev> <489040.rc2788756782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#discussion_r2788903479
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
> @@ -78,6 +79,27 @@ const main = async () => {
> [...]
>    await fs.promises.writeFile(lockFile || 'yarn.lock', lockfile.stringify(fixedData))
> +
> +  // Apply the same .git suffix and git+ prefix rewriting to package.json so
> +  // dependency URLs stay in sync with the rewritten lockfile keys
> +  const pkgJsonPath = path.join(path.dirname(lockFile || 'yarn.lock'), 'package.json')
> +  try {
> +    const pkgJson = JSON.parse(await fs.promises.readFile(pkgJsonPath, 'utf-8'))
> +    for (const field of ['dependencies', 'devDependencies', 'optionalDependencies', 'resolutions']) {

The breakage in logseq came from `devDependencies` so that's definitely needed, the same reasoning applies to `optionalDependencies` I guess. I'll remove `resolutions`.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 15:45:09 +0000
Message-ID: <489040.rc2788744649@nixpkgs.nixlore.dev>
In-Reply-To: <489040.patch.e0cccf48ac61@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev> <489040.patch.e0cccf48ac61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#discussion_r2788744649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
> @@ -78,6 +79,27 @@ const main = async () => {
> [...]
> +          if (verbose) console.log(`Rewriting package.json ${field}.${name}: ${version} -> ${rewritten}`)
> +          pkgJson[field][name] = rewritten
> +        }
> +      }
> +    }
> +    await fs.promises.writeFile(pkgJsonPath, JSON.stringify(pkgJson, null, 2) + '\n')
> +  } catch (e) {
> +    // package.json may not exist (e.g. when run standalone)

Maybe we can simply check before the `try catch` block if `${pkgJsonPath}` file exists? I'm not fluent in JS, but if errors will be thrown without a `try catch` block, it could make things even simpler.

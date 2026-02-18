From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.28.0 -> 10.30.0
Date: Wed, 18 Feb 2026 17:31:20 +0000
Message-ID: <488068.c3922177639@nixpkgs.nixlore.dev>
In-Reply-To: <488068@nixpkgs.nixlore.dev>
References: <488068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488068#issuecomment-3922177639
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some investigation into why prisma is failing and I believe it might be related to https://github.com/pnpm/pnpm/issues/10187

In particular, the value of `deps`,
https://github.com/NixOS/nixpkgs/blob/958556a89ccbbb700e669037e02a3f7bb8a7a878/pkgs/by-name/pr/prisma_7/package.nix#L68-L69
includes a bunch of dependencies from `node_modules` in pnpm 10.29.1 and above:

pnpm 10.28.0 ([before.json](https://bin.diogotc.com/AXjP1fhpd9e.json)):

```
$ cat before.json | jq -r '[.. | strings | select(startswith("link:../")) | sub("^link:../"; "")] | unique[]'
config
debug
engines
fetch-engine
get-platform
```

pnpm 10.29.1 ([after.json](https://bin.diogotc.com/x7uxAeNyh1g.json)):

```
$ cat after.json | jq -r '[.. | strings | select(startswith("link:../")) | sub("^link:../"; "")] | unique[]'
../node_modules/.pnpm/@eslint+eslintrc@3.3.0/node_modules/@eslint/eslintrc
../node_modules/.pnpm/@eslint+js@9.30.0/node_modules/@eslint/js
../node_modules/.pnpm/@eslint-community+eslint-plugin-eslint-comments@4.4.1_eslint@9.22.0_jiti@2.4.2_/node_modules/@eslint-community/eslint-plugin-eslint-comments
../node_modules/.pnpm/@microsoft+api-extractor@7.52.11_@types+node@20.19.25/node_modules/@microsoft/api-extractor
../node_modules/.pnpm/@octokit+graphql@8.2.1/node_modules/@octokit/graphql
../node_modules/.pnpm/@octokit+rest@21.1.1/node_modules/@octokit/rest
../node_modules/.pnpm/@sindresorhus+slugify@2.2.1/node_modules/@sindresorhus/slugify
../node_modules/.pnpm/@size-limit+file@11.2.0_size-limit@11.2.0/node_modules/@size-limit/file
../node_modules/.pnpm/@slack+webhook@7.0.5/node_modules/@slack/webhook
../node_modules/.pnpm/@types+benchmark@2.1.5/node_modules/@types/benchmark
../node_modules/.pnpm/@types+graphviz@0.0.39/node_modules/@types/graphviz
../node_modules/.pnpm/@types+resolve@1.20.6/node_modules/@types/resolve
../node_modules/.pnpm/@typescript-eslint+eslint-plugin@7.15.0_@typescript-eslint+parser@7.15.0_eslint@9.22.0__92df84d5cb3c87bd75eeb6fd81fd1e3f/node_modules/@typescript-eslint/eslint-plugin
../node_modules/.pnpm/@typescript-eslint+parser@7.15.0_eslint@9.22.0_jiti@2.4.2__typescript@5.4.5/node_modules/@typescript-eslint/parser
../node_modules/.pnpm/@typescript-eslint+utils@7.15.0_eslint@9.22.0_jiti@2.4.2__typescript@5.4.5/node_modules/@typescript-eslint/utils
../node_modules/.pnpm/@vitest+coverage-v8@3.2.4_vitest@3.2.4_@types+debug@4.1.12_@types+node@20.19.25_jiti@2._f171a82e3131fa242ec0446c4e6f01ea/node_modules/@vitest/coverage-v8
../node_modules/.pnpm/arg@5.0.2/node_modules/arg
../node_modules/.pnpm/batching-toposort@1.2.0/node_modules/batching-toposort
../node_modules/.pnpm/buffer@6.0.3/node_modules/buffer
../node_modules/.pnpm/decimal.js-light@2.5.1/node_modules/decimal.js-light
../node_modules/.pnpm/dotenv-cli@8.0.0/node_modules/dotenv-cli
../node_modules/.pnpm/esbuild-register@3.6.0_esbuild@0.25.5/node_modules/esbuild-register
../node_modules/.pnpm/esbuild@0.25.5/node_modules/esbuild
../node_modules/.pnpm/eslint-config-prettier@10.1.8_eslint@9.22.0_jiti@2.4.2_/node_modules/eslint-config-prettier
../node_modules/.pnpm/eslint-plugin-import-x@4.6.1_eslint@9.22.0_jiti@2.4.2__typescript@5.4.5/node_modules/eslint-plugin-import-x
../node_modules/.pnpm/eslint-plugin-jest@28.11.0_@typescript-eslint+eslint-plugin@7.15.0_@typescript-eslint+p_6ed623e94f9545babbc07503e9a3cb7b/node_modules/eslint-plugin-jest
../node_modules/.pnpm/eslint-plugin-local-rules@3.0.2/node_modules/eslint-plugin-local-rules
../node_modules/.pnpm/eslint-plugin-prettier@5.5.4_eslint-config-prettier@10.1.8_eslint@9.22.0_jiti@2.4.2___e_935f3a5ec8296509c45cf0c1bbaeff3e/node_modules/eslint-plugin-prettier
../node_modules/.pnpm/eslint-plugin-simple-import-sort@12.1.1_eslint@9.22.0_jiti@2.4.2_/node_modules/eslint-plugin-simple-import-sort
../node_modules/.pnpm/eslint@9.22.0_jiti@2.4.2/node_modules/eslint
../node_modules/.pnpm/format-util@1.0.5/node_modules/format-util
../node_modules/.pnpm/globals@16.0.0/node_modules/globals
../node_modules/.pnpm/globby@11.1.0/node_modules/globby
../node_modules/.pnpm/graphviz-mit@0.0.9/node_modules/graphviz-mit
../node_modules/.pnpm/husky@9.1.7/node_modules/husky
../node_modules/.pnpm/is-ci@4.1.0/node_modules/is-ci
../node_modules/.pnpm/lint-staged@15.4.3/node_modules/lint-staged
../node_modules/.pnpm/p-map@4.0.0/node_modules/p-map
../node_modules/.pnpm/p-reduce@3.0.0/node_modules/p-reduce
../node_modules/.pnpm/p-retry@4.6.2/node_modules/p-retry
../node_modules/.pnpm/prettier@2.8.8/node_modules/prettier
../node_modules/.pnpm/prettier@3.6.2/node_modules/prettier
../node_modules/.pnpm/regenerator-runtime@0.14.1/node_modules/regenerator-runtime
../node_modules/.pnpm/resolve@1.22.10/node_modules/resolve
../node_modules/.pnpm/safe-buffer@5.2.1/node_modules/safe-buffer
../node_modules/.pnpm/semver@7.7.0/node_modules/semver
../node_modules/.pnpm/size-limit@11.2.0/node_modules/size-limit
../node_modules/.pnpm/spdx-exceptions@2.5.0/node_modules/spdx-exceptions
../node_modules/.pnpm/spdx-license-ids@3.0.21/node_modules/spdx-license-ids
../node_modules/.pnpm/staged-git-files@1.3.0/node_modules/staged-git-files
../node_modules/.pnpm/ts-node@10.9.2_@swc+core@1.11.5_@types+node@20.19.25_typescript@5.4.5/node_modules/ts-node
../node_modules/.pnpm/ts-toolbelt@9.6.0/node_modules/ts-toolbelt
../node_modules/.pnpm/tsx@4.19.3/node_modules/tsx
../node_modules/.pnpm/turbo@2.5.6/node_modules/turbo
../node_modules/.pnpm/vitest@3.2.4_@types+debug@4.1.12_@types+node@20.19.25_jiti@2.4.2_terser@5.27.0_tsx@4.19.3_yaml@2.7.0/node_modules/vitest
../node_modules/.pnpm/wrangler@3.114.15_@cloudflare+workers-types@4.20251117.0/node_modules/wrangler
../node_modules/.pnpm/zx@8.4.1/node_modules/zx
config
debug
engines
fetch-engine
get-platform
```

Probably adjusting the `jq` query would fix the issue, I'm currently investigating.

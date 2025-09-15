From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Mon, 15 Sep 2025 22:13:06 +0000
Message-ID: <442505.c3294141405@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3294141405
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this broke `sharkey`:
```console
sharkey>  ERR_PNPM_OUTDATED_LOCKFILE  Cannot install with "frozen-lockfile" because pnpm-lock.yaml is not up to date with <ROOT>/package.json
sharkey> 
sharkey> Note that in CI environments this setting is true by default. If you still need to run install in such cases, use "pnpm install --no-frozen-lockfile"
sharkey> 
sharkey>     Failure reason:
sharkey>     specifiers in the lockfile ({"js-yaml":"4.1.0","@misskey-dev/eslint-plugin":"2.1.0","@types/node":"22.15.2","@typescript-eslint/eslint-plugin":"8.31.0","@typescript-eslint/parser":"8.31.0","cross-env":"7.0.3","cssnano":"7.0.6","esbuild":"0.25.3","eslint":"9.25.1","execa":"9.5.2","fast-glob":"3.3.3","glob":"11.0.2","globals":"16.1.0","ignore-walk":"7.0.0","ncp":"2.0.0","pnpm":"9.6.0","postcss":"8.5.3","start-server-and-test":"2.0.11","tar":"7.4.3","terser":"5.39.0","typescript":"5.8.3","cypress":"14.3.2"}) don't match specs in package.json ({"@misskey-dev/eslint-plugin":"2.1.0","@types/node":"22.15.2","@typescript-eslint/eslint-plugin":"8.31.0","@typescript-eslint/parser":"8.31.0","cross-env":"7.0.3","esbuild":"0.25.3","eslint":"9.25.1","fast-glob":"3.3.3","glob":"11.0.2","globals":"16.1.0","ncp":"2.0.0","pnpm":"9.6.0","ignore-walk":"7.0.0","start-server-and-test":"2.0.11","tar":"7.4.3","js-yaml":"4.1.0","cypress":"14.3.2"})
```

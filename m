From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Sat, 23 May 2026 00:17:46 +0000
Message-ID: <522703.c4523482979@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4523482979
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that `autobrr` fails on darwin, could it be an issue with the GHA runner? Can someone test it on a real darwin machine?

On the GHA build it fails before reaching the changed lines in this PR:
end of autobrr logs
```console
2026-05-22T10:48:15.3021840Z autobrr-web-pnpm-deps> /nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1827:  4628 Abort trap: 6              pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
2026-05-22T10:48:34.6122700Z error: Cannot build '/nix/store/bqa246qv6wllgkxs99s86by95x2n82aw-autobrr-web-pnpm-deps.drv'.
2026-05-22T10:48:34.6124310Z        Reason: builder failed with exit code 134.
2026-05-22T10:48:34.6125080Z        Output paths:
2026-05-22T10:48:34.6126610Z          /nix/store/pfmli4mfwfnhwy5xh7hc1c7c8d65j9in-autobrr-web-pnpm-deps
2026-05-22T10:48:34.6127800Z        Last 25 log lines:
2026-05-22T10:48:34.6128350Z        > + react-select 5.10.2
2026-05-22T10:48:34.6128940Z        > + react-textarea-autosize 8.5.9
2026-05-22T10:48:34.6129500Z        > + stacktracey 2.2.0
2026-05-22T10:48:34.6130150Z        > + tailwind-lerp-colors 1.2.6
2026-05-22T10:48:34.6130790Z        > + tailwindcss 4.2.4
2026-05-22T10:48:34.6131390Z        > + workbox-window 7.4.0
2026-05-22T10:48:34.6132060Z        > + zod 4.4.1
2026-05-22T10:48:34.6132590Z        > + zod-formik-adapter 2.0.0
2026-05-22T10:48:34.6133300Z        >
2026-05-22T10:48:34.6133770Z        > devDependencies:
2026-05-22T10:48:34.6134390Z        > + @eslint/js 10.0.1
2026-05-22T10:48:34.6134950Z        > + @rollup/wasm-node 4.60.2
2026-05-22T10:48:34.6135550Z        > + eslint 10.3.0
2026-05-22T10:48:34.6136110Z        > + eslint-plugin-import 2.32.0
2026-05-22T10:48:34.6138390Z        > + eslint-plugin-react 7.37.5
2026-05-22T10:48:34.6139150Z        > + eslint-plugin-react-hooks 7.1.1
2026-05-22T10:48:34.6139820Z        > + eslint-plugin-react-refresh 0.5.2
2026-05-22T10:48:34.6140620Z        > + eslint-watch 8.0.0
2026-05-22T10:48:34.6141220Z        > + globals 17.5.0
2026-05-22T10:48:34.6141790Z        > + ts-node 10.9.2
2026-05-22T10:48:34.6142400Z        > + typescript 6.0.3
2026-05-22T10:48:34.6143120Z        > + vite 8.0.10
2026-05-22T10:48:34.6143710Z        > + vite-plugin-pwa 1.2.0
2026-05-22T10:48:34.6144300Z        > + vite-plugin-svgr 5.2.0
2026-05-22T10:48:34.6146280Z        > /nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1827:  4628 Abort trap: 6              pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
2026-05-22T10:48:34.6147540Z        For full logs, run:
2026-05-22T10:48:34.6147920Z          nix log /nix/store/bqa246qv6wllgkxs99s86by95x2n82aw-autobrr-web-pnpm-deps.drv
2026-05-22T10:48:34.6155260Z error: Cannot build '/nix/store/5k8a3kbg4jibm9ds66qg144hfbsgfl77-autobrr-web-1.79.0.drv'.
2026-05-22T10:48:34.6156810Z        Reason: 1 dependency failed.
2026-05-22T10:48:34.6157460Z        Output paths:
2026-05-22T10:48:34.6158450Z          /nix/store/hlgv0hqbal7bkhrxxgaj3ss9k53f0fx9-autobrr-web-1.79.0
2026-05-22T10:48:34.6166110Z error: Build failed due to failed dependency
2026-05-22T10:48:34.6167640Z error: Cannot build '/nix/store/g9pvza1krshbj2s4qa7wyw48byhdniws-autobrr-1.79.0.drv'.
2026-05-22T10:48:34.6168860Z        Reason: 1 dependency failed.
2026-05-22T10:48:34.6169460Z        Output paths:
2026-05-22T10:48:34.6170200Z          /nix/store/8jmj36b0pil26disvsk1r71ly872bhlg-autobrr-1.79.0
2026-05-22T10:48:34.6171070Z error: Build failed due to failed dependency
```
But passes on Hydra: https://hydra.nixos.org/build/329256136#tabs-summary

Also in both cases it generates a large number of repeating warning logs: https://cache.nixos.org/log/yzgp82np1glqbszywamblgh5iwcm5c9k-autobrr-web-1.79.0.drv

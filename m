From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pocket-id.frontend (aarch64-linux, RPI4, Lix)
Date: Tue, 12 Aug 2025 20:23:29 +0000
Message-ID: <433152.c3180910587@nixpkgs.nixlore.dev>
In-Reply-To: <433152@nixpkgs.nixlore.dev>
References: <433152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433152#issuecomment-3180910587
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is most likely unrelated to PNPM.

I'm tracing where does it fail using `breakpointHook`, for now I found these (all fail with "Illegal instruction (core dumped)"):
- `pnpm --filter pocket-id-frontend build`
- `npx vite build`
- `node node_modules/.pnpm/node_modules/.bin/vite`
- `node node_modules/.pnpm/node_modules/vite/dist/node/cli.js`
- `node node_modules/.pnpm/node_modules/vite/dist/node/chunks/dep-BHkUv4Z8.js`
- `pushd node_modules/.pnpm; node -e 'import("rollup")'; popd`
- ...
- `node node_modules/.pnpm/rollup@4.45.3/node_modules/rollup/dist/native.js`
- `pushd node_modules/.pnpm; node -e 'require("@rollup/rollup-linux-arm64-gnu")'; popd`
- `node node_modules/.pnpm/node_modules/@rollup/rollup-linux-arm64-gnu/rollup.linux-arm64-gnu.node` <- this is an ELF binary, end of source files

From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pingvin-share: drop
Date: Sat, 29 Nov 2025 19:54:11 +0000
Message-ID: <459713.c3591900486@nixpkgs.nixlore.dev>
In-Reply-To: <459713@nixpkgs.nixlore.dev>
References: <459713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459713#issuecomment-3591900486
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried the fork of pingvin-share, and it fails to build with the same error:
```
> Error:
> Cannot find module '/nix/var/nix/b/4522wmi2b7r0i18wiim9s4sxya/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js'
> Require stack:
> - /nix/store/ljpdf9l7bpi967v8bgn0s83ic37krgk6-prisma-6.18.0/lib/prisma/packages/cli/build/index.js
```

A ton of upstream issues on this: https://github.com/search?q=repo%3Aprisma%2Fprisma+%22wasm-base64%22&type=issues

The amount of complexity in this nodejs-based database client blows my mind.

Edit: I wouldn't be surprised if this was another case of `@prisma/client` and `pkgs.prisma-engines` incompatibility.

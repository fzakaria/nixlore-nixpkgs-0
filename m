From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 6.7.0 -> 6.18.0
Date: Thu, 16 Oct 2025 11:45:54 +0000
Message-ID: <451376.c3410478821@nixpkgs.nixlore.dev>
In-Reply-To: <451376@nixpkgs.nixlore.dev>
References: <451376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451376#issuecomment-3410478821
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes in these packages themselves LGTM.

`documenso` fails to build:
```
       > Prisma schema loaded from packages/prisma/schema.prisma
       > Error: 
       > Cannot find module '/build/source/node_modules/@prisma/client/runtime/query_engine_bg.postgresql.wasm-base64.js'
       > Require stack:
       > - /nix/store/l7r8bx262lw7kwwhvjdrswskcsrk7s06-prisma-6.17.1/lib/prisma/packages/cli/build/index.js
```

It sounds like it's using `prisma` CLI from nixpkgs and a mismatching version of `@prisma/client` from npm. Assuming `documenso` itself is up to date, I believe it's using [6.8.2](https://github.com/documenso/documenso/blob/06cb8b1f2313c510b08e64efb5fad3e0e7ec2daf/package-lock.json#L7549-L7570).

We probably need to either have multiple versions of `prisma` available in `nixpkgs` (so that `documenso` could use a hypothetical `prisma_6_8` package instead) or patch `documenso` to use the version of Prisma matching the version in nixpkgs.

cc @happysalada

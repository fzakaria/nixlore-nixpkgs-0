From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Fri, 16 Oct 2026 20:49:33 +0000
Message-ID: <569968.c6224428262@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-6224428262
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

went looking around for others that were similarly affected and saw https://github.com/NetBSD/pkgsrc-wip/commit/a7821a808072cbe01d16b642f852d5ff5b25044a recently updated pnpm to 12.12.0 by:

- Fetching enhanced-resolve, graceful-fs, and tapable directly from npm
- Using esbuild to generate cas-loader.mjs.inc before the Cargo build

The implementation is in https://github.com/NetBSD/pkgsrc-wip/blob/master/pnpm/Makefile

if that's a route worth investigating further, a small note that they don't apply pnpm's graceful-fs patch. I checked it though and it only adds EBUSY to the errors retried by copyFile() so I don't think that should matter

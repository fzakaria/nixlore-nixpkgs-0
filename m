From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma_6,prisma_7: use `pnpm pack` instead of `npm pack`
Date: Thu, 12 Feb 2026 19:19:11 +0000
Message-ID: <489872.r3793153161@nixpkgs.nixlore.dev>
In-Reply-To: <489872@nixpkgs.nixlore.dev>
References: <489872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489872#pullrequestreview-3793153161
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Diff looks good, but I find it weird that we manually need to resolve workspace package versions. I see without it I get `ERR_PNPM_CANNOT_RESOLVE_WORKSPACE_PROTOCOL`.

Unfortunately this still breaks after the pnpm update:
```console
prisma_6> prisma:build: Building preinstall as cjs...
prisma_6>
prisma_6>  Tasks:    34 successful, 34 total
prisma_6> Cached:    0 cached, 34 total
prisma_6>   Time:    4m35.767s
prisma_6>
          buildPhase completed in 4 minutes 41 seconds                                        
prisma_6> Scope: all 38 workspace projects
prisma_6> Lockfile is up to date, resolution step is skipped
prisma_6> Packages: +317
prisma_6>
prisma_6> Progress: resolved 317, reused 317, downloaded 0, added 317, done
prisma_6>
prisma_6> devDependencies: skipped
prisma_6>
prisma_6> Done in 2.7s using pnpm v10.29.3
prisma_6> /nix/store/gidygr7l2i5kckd3zv9kfjcymxcycw6y-stdenv-linux/setup: line 1789: cd: packages/../node_modules/.pnpm/@eslint+eslintrc@3.3.0/node_modules/@eslint/eslintrc: No such file or directory
```

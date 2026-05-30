From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Sat, 30 May 2026 08:17:36 +0000
Message-ID: <514575.c4582242077@nixpkgs.nixlore.dev>
In-Reply-To: <514575@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#issuecomment-4582242077
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only new failures are coming from `taler-merchant-core`, where  the modified `nodejs-slim_24` is failing to build:
```console
nodejs-slim-24.15.0-source> Running phase: installPhase
error: derivation '/nix/store/j94vqb8zf5cj3n7mj53yyln1bnknkicn-nodejs-slim-24.15.0-source.drv' output check for 'out' contains an illegal reference specifier 'libv8', expected store path or output name (one of [out])
error: 1 dependencies of derivation '/nix/store/5pdf3wylhsdsxginxp1l0v75r80b7l7b-taler-wallet-core-1.5.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v03sn52q53y5i185lj22bqnbafmr49kg-taler-merchant-1.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ch58qj68q0b4mgry5bgi353pdjv82vbm-taler-mdb-1.3.0.drv' failed to build
```

And `zipline` fails with slim:
```console
zipline> Progress: resolved 1031, reused 1030, downloaded 0, added 1031, done
zipline> node_modules/.pnpm/@parcel+watcher@2.5.6/node_modules/@parcel/watcher: Running install script...
zipline> node_modules/.pnpm/@parcel+watcher@2.5.6/node_modules/@parcel/watcher: Running install script, done in 78ms
zipline> node_modules/.pnpm/@prisma+engines@6.13.0/node_modules/@prisma/engines: Running postinstall script, done in 276msles/.pnpm/sharp@0.34.5/node_modules/sharp: Running install script...
zipline> node_modules/.pnpm/argon2@0.44.0/node_modules/argon2: Running install script...
zipline> node_modules/.pnpm/esbuild@0.27.1/node_modules/esbuild: Running postinstall script...
zipline> node_modules/.pnpm/esbuild@0.27.1/node_modules/esbuild: Running postinstall script, done in 117mspline>
zipline>
error: builder for '/nix/store/s2jhnf9bv5jc6v5y9bzcxv8ph469m5jy-zipline-4.6.1.drv' failed with exit code 1
```

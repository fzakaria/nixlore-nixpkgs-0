From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Tue, 19 May 2026 15:15:44 +0000
Message-ID: <521248.c4489212205@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#issuecomment-4489212205
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > error: hash mismatch in fixed-output derivation '/nix/store/1fh5a3n9hyzsqcmyamh204cmain5xf7k-openclaw-pnpm-deps.drv':
> > > specified: sha256-Uh1FZBNRhvnYOMx9EFJp5IRrnuXjdq1MIW0fi0GIGEA=
> > > got:    sha256-q6UCoZ2+mrzJc1oSXmPPA6wHausV1cy0xMssfgvEfXU=
> > 
> > 
> > on Nix OS aarch64
> 
> I just checked my aarch64-linux action's log and got
> 
> ```
> 2026-05-17T16:22:59.6171040Z error: hash mismatch in fixed-output derivation '/nix/store/1fh5a3n9hyzsqcmyamh204cmain5xf7k-openclaw-pnpm-deps.drv':
> 2026-05-17T16:22:59.6172130Z          specified: sha256-Uh1FZBNRhvnYOMx9EFJp5IRrnuXjdq1MIW0fi0GIGEA=
> 2026-05-17T16:22:59.6172748Z             got:    sha256-NCXWhdQT5YPD/zRvDRBQ+i9fcHH33r7Ix3jg27NSnI8=
> ```
> 
> Why are we getting different hashes? Does pnpm 11 break something?

The pnpm database was tracking the sideEffects' checkedAt, I added some code to remove it.

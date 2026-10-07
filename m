From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata, tcl: only use bashNonInteractive where available
Date: Wed, 07 Oct 2026 14:29:35 +0000
Message-ID: <570196.c6040134263@nixpkgs.nixlore.dev>
In-Reply-To: <570196@nixpkgs.nixlore.dev>
References: <570196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570196#issuecomment-6040134263
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be self-explanatory.
> 
> CC @SFrijters please keep this in mind going forward! :)

Thanks, I (obviously) didn't realize this was a thing...

`bashNonInteractive` is present in `buildInputs` a bunch more packages (even before I started adding them for patching with `strictDeps`) - is the reason that (only) these now got fixed that these are so low-level that they break the world immediately, and the others are untested / rarely used?

The new pattern is a bit annoying / verbose though - do you think it would be possible to co-opt `runtimeShell(Package)` to abstract this away? It's currently always (?) `runtimeShellPackage = bashNonInteractive;`, but maybe it could be some different shell on platforms that don't have it?

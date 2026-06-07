From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: add `apply` option
Date: Sun, 07 Jun 2026 11:54:29 +0000
Message-ID: <528474.c4642435151@nixpkgs.nixlore.dev>
In-Reply-To: <528474@nixpkgs.nixlore.dev>
References: <528474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528474#issuecomment-4642435151
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Wouldn't #163601 solve this
> 
> Yes, `types.postTransform` is a much better approach and seems to be targeted at my use-case.

On a second look, I believe my use-case would run into this limitation of `postTransform`:

> Does not support type-merging, as functions do not compose commutatively.
>
> That said, we could treat null as the identity function and treat it specially, as it does compose.
>
> However, that does not solve the problem that we can't type-merge a `postTransform $x` and an `$x`, as one may expect to be able to.
> For the best `ux`, `postTransform` should probably get special treatment in the type merging algorithm.

...at least, in its current form.

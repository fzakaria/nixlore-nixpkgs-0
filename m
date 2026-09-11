From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages: add withPackages to coq, refer to fixpoint in withPackages
Date: Fri, 11 Sep 2026 10:03:23 +0000
Message-ID: <561672.c5632820375@nixpkgs.nixlore.dev>
In-Reply-To: <561672@nixpkgs.nixlore.dev>
References: <561672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561672#issuecomment-5632820375
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was told on zulip that coq doesn't need `withPackages` because it is merely a compatibility package. However, without `withPackages` I do not know an alternative way to meet the following requirements:
> 
>  * build a derivation with rocqide (afaik requires the `coq` compatibility package)
>  * make libraries available to the rocqide (afaik requires `withPackage`)

With nixpkgs checked out to the branch from #544993, otherwise you don't have a `rocqide` package available, the following command works:

```
$ nix-shell -I nixpkgs=. -p "rocqPackages.rocq-core.withPackages (p: [p.equations p.rocqide])"
```

Then, I have a `rocqide` binary which I can execute and in which I can run `From Equations Require Import Equations.` successfully.

However, contrary to your claim, it appears that `rocqide` does not require the `coq` compat binaries.

Now, let's assume you do need the compat binaries for another use case, the following command works:

```
$ nix-shell -p "rocqPackages.rocq-core.withPackages (p: [p.equations p.coq])"
```

Then, I have a `coqtop` binary in which I can run `From Equations Require Import Equations.` successfully.

I don't think that bringing `coq.withPackages` would change anything here.

From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: pass `lib` to config function
Date: Fri, 31 Oct 2025 09:28:36 +0000
Message-ID: <457120.c3472104264@nixpkgs.nixlore.dev>
In-Reply-To: <457120@nixpkgs.nixlore.dev>
References: <457120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457120#issuecomment-3472104264
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Evaluating that pkgs argument requires computing the Nixpkgs fixpoint, which requires checking whether the derivations used in the Nixpkgs bootstrap have valid licenses.
> 
> Do you know where that happens specifically? I've got a suspicion that the infinite recursion is caused by the fact that attribute sets are strict in their keys and somewhere along the way during bootstrapping the presence or absence of a value depends on something that it shouldn't.

I think it's more fundamental and difficult to fix than that :(

Evaluating `pkgs` starts here: https://github.com/NixOS/nixpkgs/blob/08dacfca559e1d7da38f3cf05f1f45ee9bfd213c/pkgs/top-level/default.nix#L169-L182

Based on the `--show-stack` output when I hit the recursion error, the package evaluation that is getting its licensed checked and triggering the infinite recursion is this one – checking binutils from stage1 of the bootstrap at the start of stage2.

https://github.com/NixOS/nixpkgs/blob/08dacfca559e1d7da38f3cf05f1f45ee9bfd213c/pkgs/stdenv/linux/default.nix#L380

I agree evaluating the keys in `pkgs` is the problem. I imagine having things set up so that we can work out all the names in `pkgs` without evaluating the bootstrap cycle would be very difficult to achieve, and I think it's correct that we check the licenses when evaluating the bootstrap cycle.

I have the impression the reason NixOS modules get passed `lib` as well as `pkgs` is for essentially this same reason: the `lib` that gets passed is one that doesn't require the Nixpkgs bootstrap being evaluated. And therefore I strongly expect there's no fix here that just skips evaluating something that doesn't need to be evaluated.

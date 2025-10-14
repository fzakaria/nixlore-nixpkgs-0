From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "devShellTools.unstructuredDerivationInputEnv: Match passAsFile basename"
Date: Tue, 14 Oct 2025 16:26:22 +0000
Message-ID: <451929.c3402707599@nixpkgs.nixlore.dev>
In-Reply-To: <451929@nixpkgs.nixlore.dev>
References: <451929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451929#issuecomment-3402707599
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I gather Lix doesn't have that builtin. I did not expect that.

IIUC, it was introduced in Nix 2.19, so shortly after forking.

> I'd prefer to deal with optional features like this through Nixpkgs `config`, i.e. make it conditional on `config.enableConvertHash or false` and then fail nicely on evaluators that don't support it. (I guess we don't want to resort to IFD)
> That way we don't have the `builtins?${foo}` impurity, and no loss of functionality either.
> It also aligns with other features including build features like ca-derivations.

I don't have much of an opinion on that, mostly because I can't tell why the matching filename is important in the first place. The original TODO comment mentioned that it was something "nice to have", which makes me assume that this is not something that should be configurable at all. Of course, if this is an actual feature that changes things in a meaningful way, then it could be configurable.

> I guess we can discuss more in depth on a reapply PR, for now I approve of reverting.

That seems like a good plan to unblock the other PR, yes.

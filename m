From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Sat, 31 Jan 2026 10:08:23 +0000
Message-ID: <483216.c3828079928@nixpkgs.nixlore.dev>
In-Reply-To: <483216@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216#issuecomment-3828079928
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! The individual comments were addressed, and the treewide was updated.

> Grepped for `domain = "codeberg.org"`, can you also migrate these to `fetchFromCodeberg`? I think a new commit would be preferable:
> 
>     * pkgs/by-name/xr/xrsh/package.nix
> 
>     * pkgs/applications/networking/browsers/librewolf/src.nix
> 
>     * pkgs/by-name/go/gotosocial/package.nix
> 
>     * pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> 

I've updated the treewide commit, since it had a conflict and adding these wouldn't be too much of a hassle.

> In your last commit, what is the reason for the second sed call, shouldn't the first one catch trivial instances?

The reason is, as usual, because I'm bad at programming. I know I could probably have done it in a nicer way, but I couldn't be bothered for such a quick task.

> I wonder if it can introduce other issues: what if a package has a codeberg source AND non-codeberg gitea source (e.g. a subpackage in the same file)?

Eval should catch edge cases like that, but I don't think we have any.

> (Slightly related: in another PR `programs.forgejo-actions-runner`module would be nice that acts as `programs.gitea-actions-runner` with `programs.gitea-actions-runner.package = pkgs.forgejo-runner`, what do you think?)

I think it's a wonderful idea, and probably reasonably easy to implement given that options don't store their original path in their attributes. I'll attempt this in another PR.

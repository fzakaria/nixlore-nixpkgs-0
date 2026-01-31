From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Sat, 31 Jan 2026 10:27:30 +0000
Message-ID: <483216.r3732239249@nixpkgs.nixlore.dev>
In-Reply-To: <483216@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216#pullrequestreview-3732239249
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> > In your last commit, what is the reason for the second sed call, shouldn't the first one catch trivial instances?
> 
> The reason is, as usual, because I'm bad at programming. I know I could probably have done it in a nicer way, but I couldn't be bothered for such a quick task.

Now I realized: you wanted to replace the import at the top, in this case including the comma is safer:
```fish
    sed -i 's/fetchFromGitea,/fetchFromCodeberg,/g' $i
```

> 
> > I wonder if it can introduce other issues: what if a package has a codeberg source AND non-codeberg gitea source (e.g. a subpackage in the same file)?
> 
> Eval should catch edge cases like that, but I don't think we have any.

I can never be too sure about that when working with FODs, just in case I quickly scrolled through the treewide.
There was a file with 2 gitea sources, but both was hosted on codeberg. Overall no issues in the diff!

Reviewed-by: gepbird <gepbird@users.noreply.github.com>

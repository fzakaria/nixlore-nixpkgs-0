From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] vendor patches from opened prs
Date: Tue, 02 Jun 2026 18:27:43 +0000
Message-ID: <476406.c4605836518@nixpkgs.nixlore.dev>
In-Reply-To: <476406@nixpkgs.nixlore.dev>
References: <476406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476406#issuecomment-4605836518
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually all of these are packaging errors, since PR functionality on a repo can be disabled later on even after the PR is merged:

```
rg 'url.*/pull/' -g '*.nix'
```

returns 138 results. PR patches should **always** be either fetched via the actual commit(s) once merged, or vendored.

> When fetching patches from open PRs, if the PR author is also the corresponding Nixpkgs maintainer, it is not clear whether vendoring is better or worse.

I think that's irrelevant, nixpkgs should not be beholden to the whims of upstreams (other than, obviously, upstream deleting the repo entirely, which is easy to respond to).

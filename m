From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Wed, 20 May 2026 08:48:34 +0000
Message-ID: <521260.c4496394793@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4496394793
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if the merge workflow would re-set the target branch of this PR since otherwise the GitHub UI doesn't register that the merged-in commits are already in staging which is a little annoying. I have been doing this manually basically everytime I open this PR, but in theory, it should be possible to do this automatically.

I was thinking of something like this:

```
curl -L \
  -X PATCH \
  -H "Accept: application/vnd.github+json" \
  -H "X-GitHub-Api-Version: 2026-03-10" \
  https://api.github.com/repos/nixos/nixpkgs/pulls/$HASKELL_UPDATES_PR \           
  -d '{"base":"staging"}'
```

Unfortunately, I am unable to create a token that would allow me to do this due to the new NixOS organization policy (https://github.com/NixOS/org/issues/247#issuecomment-4447783439?).

@wolfgangwalther, since you know more about everything regarding this, what do you think of this idea? Presumably, it'd best be a separate workflow from the merge workflow as well.

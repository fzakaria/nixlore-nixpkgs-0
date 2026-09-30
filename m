From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.amazonka-dynamodb: unbreak by packaging amazonka-dynamodb-attributevalue
Date: Wed, 30 Sep 2026 10:38:38 +0000
Message-ID: <568551.c5909528060@nixpkgs.nixlore.dev>
In-Reply-To: <568551@nixpkgs.nixlore.dev>
References: <568551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568551#issuecomment-5909528060
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this! The overall approach looks sensible, and reusing the existing `amazonkaSrc` seems like the right way to package the missing dependency.
A couple of small things I noticed:
1. `unmarkBroken` only resets `broken = false`; it does not restore `hydraPlatforms`, which was set to `[]` when the package was marked broken. So `amazonka-dynamodb` would still be skipped by Hydra.
   Could you also apply `doDistribute`, e.g.
   ```nix
   amazonka-dynamodb = lib.pipe super.amazonka-dynamodb [
     (setAmazonkaSourceRoot "lib/services/amazonka-dynamodb")
     (addBuildDepends [ self.amazonka-dynamodb-attributevalue ])
     unmarkBroken
     doDistribute
   ];
   ```
2. I'm not sure `jailbreak = true` is needed here. The comment mentions the `aeson` upper bound, but nixpkgs currently has `aeson 2.2.4.1`, which still satisfies the upstream `^>=2.2` constraint.
   Could you try building without the jailbreak? If another dependency bound requires it, mentioning that specific dependency/version in the comment would make the reason clearer.

One related thing I noticed, but this doesn't need to block this PR: `amazonka-dynamodb-streams` at the same pinned upstream revision also depends on `amazonka-dynamodb-attributevalue`, so it may need a similar fix in a follow-up.

Thanks again for the fix!

From: "vijaykumarsvami" <vijaykumarsvami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.amazonka-dynamodb: unbreak by packaging amazonka-dynamodb-attributevalue
Date: Wed, 30 Sep 2026 11:08:31 +0000
Message-ID: <568551.c5909949479@nixpkgs.nixlore.dev>
In-Reply-To: <568551@nixpkgs.nixlore.dev>
References: <568551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568551#issuecomment-5909949479
X-GitHub-Login: vijaykumarsvami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviewing and providing the helpful feedback!
I tried addressing nd found:

1. Added `doDistribute` — you're right, `unmarkBroken` alone left `hydraPlatforms = []`.
   Verified `hydraPlatforms` now has 79 entries, and 
2. Removed `jailbreak` and rebuilt — confirmed it's not needed, aeson 2.2.4.1 satisfies
   `^>=2.2` as you noted. Builds correctly without it, 
3. also included the `amazonka-dynamodb-streams` fix in this PR rather than a follow-up —
   confirmed it does depend on `amazonka-dynamodb-attributevalue` (same pinned rev) and
   was failing (`nix-build` refuses it as `broken`) without this. Same pattern as
   `amazonka-dynamodb`, build-verified.

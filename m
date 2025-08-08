From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: run more of them in ci and hydra
Date: Fri, 08 Aug 2025 13:02:31 +0000
Message-ID: <428706.c3167837726@nixpkgs.nixlore.dev>
In-Reply-To: <428706@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706#issuecomment-3167837726
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I guess the big question is whether we really want to add all these calls to `pkgsCross` and friends to Eval. This will likely increase Eval time significantly, if it already increased memory usage for it that way.

An alternative would be to explicitly *not* recurse into these attrsets, but add comments explaining why.

(I do think the change to an attrset instead of a list is a good one in any case, we should keep that)

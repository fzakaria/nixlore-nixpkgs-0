From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 15:32:35 +0000
Message-ID: <428076.c3113934048@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3113934048
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right. I thought we might do some other checks against the minimal version too. I think it would be good to have more thorough checks of eval against what we claim as our baseline – especially, checks that no derivation/output hashes change! – but I assume it would probably have to wait for merge queues.

I wonder whether we should do all our Eval with the version that is closest to the minimum, aka 2.3 now or 2.18 after this PR. And then only do the additional parse checks with latest versions.

In theory, we could also run one version on push events (the target branch) and one version on pull requests. Then, if we get "fake rebuilds", aka some where we didn't actually change the code, but still got different hashes, we'd know something is up.

In practice, this should only happen when introducing a new Nix/Lix version, which would only happen when updating the pinned nixpkgs for CI.

(theoretically, it could happen when somebody introduces code to trigger an edge-case, that we didn't hit before... but that's unlikely, I think - also these would appear as rebuilds in *every* PR, so should be quite visible if suddenly a comment-only-change causes rebuilds)

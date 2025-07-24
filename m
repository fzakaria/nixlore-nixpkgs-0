From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/pinned: update
Date: Thu, 24 Jul 2025 10:47:44 +0000
Message-ID: <427437.c3112985078@nixpkgs.nixlore.dev>
In-Reply-To: <427437@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437#issuecomment-3112985078
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what the plans / progress are for backporting the recent CVE patches to Nix 2.3?

I looked into this a bit more.
- https://github.com/NixOS/nixpkgs/pull/420974#issuecomment-3018393216 mentions the intent to backport "the most critical patches".
- The work is going on in https://github.com/tvlfyi/nix/pull/5, but doesn't look like it's finished already. Especially considering that some of these CVE have not been worked on at all, yet. (and it's unclear if they ever will be)
- It doesn't look like we will get a cached version of nix 2.3 any time soon, again.

Since we surely don't want to block this PR / updates to CI indefinitely, I will do the following:
- Remove Nix 2.3 from the CI parse check to unblock this PR.
- Open a new PR to drop Nix 2.3 entirely, since we can't test for it. Ofc, this will be subject to discussion and it ultimately doesn't need to be done at all, if the patches can be backported - but the discussion about it will be decoupled from advancing the CI pin (and nixfmt'ing the tree etc.).

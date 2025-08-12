From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 14:07:34 +0000
Message-ID: <433057.c3179504501@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179504501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I’d at least merge a PR that fixes an eval issue on Nix 2.18, currently. Supporting upgrades from 23.11 seems like a good thing

Note that this level of support is still possible with the new features-based approach. We just don't commit to "full support" for Nix 2.18 anymore. It might work, it might not.

It's orthogonal to this PR. No matter whether we do "min ver" or "features", we always have:
- 100% support as in: we build with this version on hydra
- "full" support as in: we do Eval Nixpkgs with this version regularly and commit to fixing regressions.
- "some" support as in: we're not testing it via Eval, but we're also not blocking evaluation of Nixpkgs with it in `default.nix`.
- no support as in: we're knowingly using features that this version doesn't support and are blocking it in `default.nix`.

Traditionally, the "some support" category has been a lot bigger. We have recently cut it down from both sides:
- raised minver from 2.3 to 2.18
- started regular Eval with all Lix and Nix versions available in Nixpkgs.

While "some" is a lot smaller now, it will always remain. Currently it includes versions like Nix 2.18, 2.19, 2.20, 2.21, 2.22, 2.23, 2.25, 2.26, 2.27 and Lix 2.90, I think.

This is not going away. I am hoping, though, that with the approach in this PR we are moving towards a better _communication_ of these facts. We are not simply communicating "You need Nix >= 2.18" anymore, which might be misleading as in "We are sure Nix 2.18 will work".

(although yes, I agree, the difference between "full" and "some" is not clearly communicated anywhere, still)

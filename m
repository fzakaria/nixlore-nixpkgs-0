From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Fri, 15 Aug 2025 10:58:41 +0000
Message-ID: <426260.c3191250824@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3191250824
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is to say, if we are not screwing up, it is _always_ possible to upgrade lixPackageSets.stable _during a nixpkgs stable release.
> [...]
> If there were no regressions, these would be the same thing.

OK, so let's assume that latest Lix is always backported and becomes the new `stable` on the release branch as well. Then the above mentioned strategies collapse into two strategies: +1 or +2.

> So far in Lix development, we've not really had a release that had significant _unknown_ defects in it upon release since we have pretty strong QA on the main branch. Maybe we can keep stable-1 around with minimal maintenance in case something gets really blown up,

Yeah, if that's only ever going to be an unintended thing, then +1 should be enough. Just to make sure we can verify Nixpkgs still evaluating properly for those who are not on the latest stable NixOS version, yet.

In practical consequences this means:
- Make Lix 2.93 the new `stable`.
- Backport this change to NixOS 25.05.
- Then Lix 2.91 can be dropped immediately in unstable.
- Lix 2.91 can not be dropped from NixOS 25.05, though, because it is still latest/stable in NixOS 24.11.

This means Lix 2.91 would still have to be supported until November. At least basic support as in: If there is anything security critical coming up, this would be fixed, so that the package doesn't need to be marked insecure.

Does that make sense?

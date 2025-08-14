From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Thu, 14 Aug 2025 21:55:16 +0000
Message-ID: <426260.c3189970445@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3189970445
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideologically:
- Lix does *not* maintain stable releases unless there is a good excuse to use one (e.g. known regressions, for which we have had a horrible few months, mostly due to a series of heisenbugs in external libs and a macOS kernel bug).
  - The code being unmaintained *may* be okay, but we do not intend to do major security fixes to releases we don't maintain because it is burnout fuel (i.e. the last CVE situation should not repeat)
- That is to say, if we are not screwing up, it is *always* possible to upgrade lixPackageSets.stable *during a nixpkgs stable release*, because, to the extent that there are breaking changes, they are intended to always be visible at eval time and we do our absolute best to not change the semantics of anything used by automation.
- The only reason lixPackageSets.latest is different than lixPackageSets.stable is because of known regressions in releases which forced us to maintain older versions. If there were no regressions, these would be the same thing.

So far in Lix development, we've not really had a release that had significant *unknown* defects in it upon release since we have pretty strong QA on the main branch. Maybe we can keep stable-1 around with minimal maintenance in case something gets really blown up, but backporting further than the current stable means any of those old stable releases do not receive any meaningful QA.

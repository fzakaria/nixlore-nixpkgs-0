From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sat, 26 Jul 2025 21:30:58 +0000
Message-ID: <428076.c3123405450@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3123405450
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know @flokli said he still considers 2.3 evaluation compatibility important the last time we talked about it on Matrix. That was before the vulnerabilities, though. If Tvix/Snix match 2.3, I suppose we could add those to CI? But IIRC they can’t evaluate all of Nixpkgs properly yet, so we might not want to make it load‐bearing. I could be wrong though.

Sorry for the long delay with reacting to this as all. I had a few IRL things in the last few weeks and am still lagging behind.

IMHO it's important to be able evaluate nixpkgs with Nix 2.3, and ensure we come up with the same .drv hashes [^1]. This is to ensure we don't accidentially break hashing / eval semantics. Which unfortunately happened a few times, and got surfaced by impls like Tvix/Snix, on a large testbed such as nixpkgs.

I don't use and don't think you should use Nix 2.3 on a "real" NixOS system, in daily-to-day use.

So it having known vulnerabilities (as long as they're marked as such) is fine, if it's only used as an evaluation engine / reference implementation, to ensure we stay stable with this. None of the known vulns are applicable at eval time.

I don't think Nix 2.3 usage as a builder is something we should do. But I also don't think the things people are looking forward to be able to do after bumping minver would actually change hashes between 2.3 vs 2.15.

A stdenv without the `$NIX_ATTRS_SH_FILE` shouldn't have a different drv hash when evaluated on 2.3 vs 2.15.

> The aws-sdk-cpp-old dependency of nix_2_3 is now marked broken [12db043 (#428410)](https://github.com/NixOS/nixpkgs/pull/428410/commits/12db043825cb2574093f8240b859a33ee1f0d143)

Nix 2.3 without AWS support should still evaluate derivations in nixpkgs the same as with 2.3.

---

So if we see Nix 2.3 simply as a "evaluation reference", discourage 2.3 usage on live systems by piping in a warn, and maybe build without AWS support to make the expression easier to maintain, what's the remaining language features that bumping minver would give us? Is it only path interpolation support?

---

[^1]: and yes, we absolutely should also do the same "ensure it evaluates the same" checking with Lix, as well as with Nix 2.15. Even if Nix upstream doesn't want to "support" it, if nixpkgs is promising to stay compatible with its language version, we need to test that this doesn't regress.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sat, 24 Oct 2026 19:02:02 +0000
Message-ID: <535735.c6388280211@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-6388280211
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, while I think I made my stance clear, I understand that it's lost in the infamous "hidden items" and I'd like to get back to it: as maintainer of pkgs.glibc I don't think it's wise to have non-trivial, semantics-altering downstream patches. This is not only about the risk of breaking package builds (that's something I wouldn't be too worried about), but about potential for runtime breakage.

I believe in this even more as we're living in times where vulnerabilities found leading to the need to patch vulns more often.
And sometimes we have to act pretty quickly: I've seen this first-hand while carrying out my maintainer duty on pkgs.php last Wednesday https://github.com/NixOS/nixpkgs/pull/576853 half-sick with regression tests from the CVE being broken.
It'd be my personal nightmare if security patches don't apply because of non-trivial downstream patches and having to resolve that on very short notice.
In such times I think NixOS being a distro that strongly orients on upstream rather than encouraging to be opinionated on a package-level to be very helpful.

I'm not saying this because I hate this patch (I do like it in fact!), but because we're de-facto mainstream and I do see where NixOS is being deployed to. And no, I think more experimental & innovative things in nixpkgs are fine, but rather not in one of the packages that's used on pretty much every deployed of Nix-built software (I'm aware there's a few outliers using systems where everything is linked to musl, but you get what I want to say).

Now, on how I think we should move forward:

* To my knowledge, this proposal was never brought to glibc, correct? I'd propose to do exactly that and see what they think (1) of the concept and (2) of the implementation.
    * Is Guix of @pennae's approach that's being driven in here? If I read @domenkozar's blogpost right, the per-package ld.so.cache doesn't seem to mesh well with cross-compilation, so perhaps they're interested which would lead to more interested parties.

* @blitz kindly [built a POC for an LD_AUDIT plugin implementing the same functionality](https://github.com/blitz/nix-ld-cache-lookup/). Thank you! I'll do my best to prepare a PR for nixpkgs in the next few weeks to integrate this + the setup-hook from this PR. I think that's a good way forward because
    * It's fully opt-in: we can ask people to test the plugin and report bus and they get better performance in return.
    * As @domenkozar mentioned, Guix's approach per-package ld.so.cache is proven at scale. We can do the same without forcing this into every production workload while unproven.

* In the long run I'd like to see the patches in glibc, as we all do. I want this to be an intermediate step, not the final solution.

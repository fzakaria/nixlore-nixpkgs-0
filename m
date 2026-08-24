From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{pyimg4,smart-meter-texas}: fix against asn1 3.x by adding asn1_2
Date: Mon, 24 Aug 2026 04:33:31 +0000
Message-ID: <555937.c5390771102@nixpkgs.nixlore.dev>
In-Reply-To: <555937@nixpkgs.nixlore.dev>
References: <555937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555937#issuecomment-5390771102
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Follow-up: `asn1` has no in-tree consumer that can actually use 3.x

I went looking for what else a second `asn1` would affect, by scanning every `pkgs/development/python-modules/*/default.nix` for a function argument named `asn1`:

```nix
builtins.filter
  (n: let r = builtins.tryEval (import (dir + "/${n}/default.nix"));
      in r.success && builtins.isFunction r.value && (builtins.functionArgs r.value) ? asn1)
  names
```

On `master` that returns exactly two packages: **`pyimg4`** and **`smart-meter-texas`**. Nothing else in Nixpkgs depends on `python3Packages.asn1`.

And `smart-meter-texas` turns out to be broken on 3.x too, for the same root cause. 

---

Since neither in-tree consumer can use 3.x, downgrading `python3Packages.asn1` to 2.8.0 and dropping `asn1_2` entirely is a strictly smaller diff, and I confirmed it breaks nothing in the tree.

I did not do that, because the attribute is not only consumed in-tree: downgrading it would silently hand 2.x to out-of-tree users (overlays, flakes, dev shells) who asked for the current release, and 3.x is not defective, it is just an API break neither consumer has been ported to. Keeping `asn1` at 3.3.0 and putting the two 2.x-bound consumers on `asn1_2` avoids that regression. Happy to switch to the downgrade if maintainers prefer it, it is a two-line change.

 I have proposed fix upstream for `pyimg4` in [m1stadev/PyIMG4#63](https://github.com/m1stadev/PyIMG4/pull/63).  (note that smart-[meter-texas](https://github.com/grahamwetzler/smart-meter-texas) haven't had a commit for over 2 years and seems inactive, considering open a fix PR but not confident it would be merged, should it be removed form nixpkgs?)

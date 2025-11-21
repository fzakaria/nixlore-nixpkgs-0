From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Fri, 21 Nov 2025 16:53:54 +0000
Message-ID: <463804.c3563867528@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3563867528
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft because a Sage test is failing:

```
sage-tests> sage -t --long --warn-long 30.0 --random-seed=41496462757492767431136122078652795538 /nix/store/pv2wp0k7k9jnqaqs404wr9ipjn0y54fs-sage-src-10.7/src/sage/calculus/calculus.py
sage-tests> **********************************************************************
sage-tests> File "/nix/store/pv2wp0k7k9jnqaqs404wr9ipjn0y54fs-sage-src-10.7/src/sage/calculus/calculus.py", line 1874, in sage.calculus.calculus.laplace
sage-tests> Failed example:
sage-tests>     laplace(t^n, t, s, algorithm='giac')
sage-tests> Expected:
sage-tests>     laplace(t^n, t, s)
sage-tests> Got:
sage-tests>     0
```

Indeed, I can reproduce it in the giac shell. Compare giac 1.9.0-993:
```
0>> laplace(t^n, t, s)
integrate(t^n*exp(-s*t),t,0,+infinity)
// Time 0.01
```
with giac 2.0.0-12 or 2.0.0-18:
```
0>> laplace(t^n, t, s)
0
// Time 0
```

@parisseb Is this a known change in behavior?

From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: fall back to tesseract OCR mode 12
Date: Tue, 24 Nov 2026 01:08:32 +0000
Message-ID: <573053.c7118797249@nixpkgs.nixlore.dev>
In-Reply-To: <573053@nixpkgs.nixlore.dev>
References: <573053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573053#issuecomment-7118797249
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I'd be interested in, how does psm12 perform _for us_?

(emphasis mine)

This is the crux: we don't deal with random screenshots. I asked a clanker to generate me examples where one mode works and another doesn't, and it gave me a bunch of those, including corner cases like where text image is mirrored. It's curious, but we probably don't care about mirrored images... :)

> That said, i think we need a collection of easy and problematic screenshots that we test tesseract and its settings on

Agreed in principle; and it's tangential to the mode choice: regardless of this PR, if we were to have a test corpus, we could _directly_ validate tesseract behavior instead of _indirectly_ validating it through other NixOS tests.

But I don't know of a methodology to generate these screenshots, or where we would keep the goldens (I assume nixpkgs is not a proper place).

---

We don't have too many of them btw. So it's realistic to do an exhaustive one-off regression run.

```shell
$ git grep -lE '^[[:blank:]]*[^#[:blank:]].*(wait_for_text|get_screen_text(_variants)?)[[:blank:]]*\(' -- nixos/tests | wc -l
86
```

To start simple,

We could do the following: collect all in-tree tests that use screenshot methods and run them with 12 only, and see if any tests regress. If they don't, we flip it after branch-off and watch for any regressions reported. If no one complains, we stick to 12. If we hear back, we can revisit during the cycle (either with this PR's approach, or a knob).

wdyt.

---

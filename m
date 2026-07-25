From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: label pull requests by size
Date: Sat, 25 Jul 2026 02:10:25 +0000
Message-ID: <545087.rc3649100873@nixpkgs.nixlore.dev>
In-Reply-To: <545087.rc3645269440@nixpkgs.nixlore.dev>
References: <545087@nixpkgs.nixlore.dev> <545087.rc3645269440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545087#discussion_r3649100873
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/pr-size.js b/ci/github-script/pr-size.js
> @@ -0,0 +1,45 @@
> [...]
> +    maxChangedLines: 1000,
> +    maxChangedFiles: 50,
> +  },
> +  {
> +    label: '7.size: XL',
> +    maxChangedLines: Infinity,
> +    maxChangedFiles: Infinity,
> +  },

I looked at the latest 1000 PRs. With the current proposed split:

```
XS: 660 (66.0%)
S: 173 (17.3%)
M: 111 (11.1%)
L: 39 (3.9%)
XL: 17 (1.7%)
```

I would not cut at 2 lines for r-ryantm, since it often also updates cargo / go / maven... hashes in the same patch. Maybe 5 is a better split for `XS`? Here's the same with threshold=5 for XS/S split:

```
XS: 351 (35.1%)
S: 482 (48.2%)
M: 111 (11.1%)
L: 39 (3.9%)
XL: 17 (1.7%)
```

I think XS should be larger than S, so we could use threshold=6 instead:

```
XS: 564 (56.4%)
S: 269 (26.9%)
M: 111 (11.1%)
L: 39 (3.9%)
XL: 17 (1.7%)
```

Which gives us something close to ~2 times degradation at each next step. Which is nice. WDYT?

---

On special cases: we could avoid counting deletes, only additions?.. In which case your #545047 example would transform from M to S. To downgrade your other example, we would need to also ignore (or de-boost) the number of touched files. Not sure we should ignore both though: it would mean that a patch that touches thousands of files and removes 10 lines in each would be XS - which seems obviously misclassified to me.

---

Here are calculations with deletes forced to zero in code (so only additions are counted).

With current split:

```
XS: 701 (70.1%)
S: 155 (15.5%)
M: 102 (10.2%)
L: 27 (2.7%)
XL: 15 (1.5%)
```

With S threshold moved from 10 to 5 lines:

```
XS: 645 (64.5%)
S: 211 (21.1%)
M: 102 (10.2%)
L: 27 (2.7%)
XL: 15 (1.5%)
```

And for 4:

```
XS: 611 (61.1%)
S: 245 (24.5%)
M: 102 (10.2%)
L: 27 (2.7%)
XL: 15 (1.5%)
```

---

To deal with a `drop package` scenario better, we could raise the "number of files touched" threshold from 1 to 2 (because we need to add a `throw` or `alias` entry for the dropped package). (Or 3 to also cover cases when top level list of packages is updated - that would further downgrade one of your examples from S to XS.)

With threshold XS/S=6 _and_ 2 files touched _and_ deletes ignored:

```
XS: 570 (57.0%)
S: 263 (26.3%)
M: 111 (11.1%)
L: 39 (3.9%)
XL: 17 (1.7%)
```

---

So...

1. Ignoring delete lines is probably better - to better handle drops / cleanups.
2. Ignoring both deleted lines and files touched seems wrong.
3. We should probably adjust the S/XS split threshold a bit lower. (Maybe also _slightly_ adjust other thresholds to hit a sweet spot? Just need to agree on the spot to hit.)
4. We should also allow 2 files touched for XS to accommodate for drops.

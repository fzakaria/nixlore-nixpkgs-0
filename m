From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] workflows/eval: disable swap
Date: Wed, 06 Aug 2025 18:50:18 +0000
Message-ID: <431491.c3161229617@nixpkgs.nixlore.dev>
In-Reply-To: <431491@nixpkgs.nixlore.dev>
References: <431491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431491#issuecomment-3161229617
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. Here's the thing:

Master already has a few more than 100k packages, which means it currently runs on **11** chunks before the change. release-25.05 runs on **10** chunks. Master looks like this:

```
Attribute count: 100877
Chunk size: 10000
Chunk count: 11
```

(and release-25.05 a bit less and 10)

Now, looking into the `diff-xxx` artifacts for *this* PR, we can see this for the stats:

```
  inflating: after/x86_64-linux/stats-by-chunk/00
  inflating: after/x86_64-linux/stats-by-chunk/01
  inflating: after/x86_64-linux/stats-by-chunk/02
  inflating: after/x86_64-linux/stats-by-chunk/03
  inflating: after/x86_64-linux/stats-by-chunk/04
  inflating: after/x86_64-linux/stats-by-chunk/05
  inflating: after/x86_64-linux/stats-by-chunk/06
  inflating: after/x86_64-linux/stats-by-chunk/07
  inflating: after/x86_64-linux/stats-by-chunk/08
  inflating: after/x86_64-linux/stats-by-chunk/09
  inflating: after/x86_64-linux/stats-by-chunk/10
  inflating: after/x86_64-linux/stats-by-chunk/11
  inflating: after/x86_64-linux/stats-by-chunk/12
  inflating: before/x86_64-linux/stats-by-chunk/0
  inflating: before/x86_64-linux/stats-by-chunk/1
  inflating: before/x86_64-linux/stats-by-chunk/2
  inflating: before/x86_64-linux/stats-by-chunk/3
  inflating: before/x86_64-linux/stats-by-chunk/4
  inflating: before/x86_64-linux/stats-by-chunk/5
  inflating: before/x86_64-linux/stats-by-chunk/6
  inflating: before/x86_64-linux/stats-by-chunk/7
  inflating: before/x86_64-linux/stats-by-chunk/8
  inflating: before/x86_64-linux/stats-by-chunk/9
```

We can see that once we go to 11+ chunks, the numbers become two-digit. This means the numbers *were two-digit already* for both before and after on master.

The result: The PR to master was able to match up *some* of the stats, which resulted in no error. This PR is not able to match up *any* of the files, the table is empty, and thus it can't be sorted by p_value.

---

This kind of error could theoretically also happen in the PR that moves past the 100k packages. It probably *did*. Now that we are for sure past 11 chunks, because of the chunkSize, we are unlikely to ever hit that again, except with a massive *reduction* in size of nixpkgs in terms of packages. All good.

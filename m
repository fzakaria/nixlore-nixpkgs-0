From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove unused let in definitions
Date: Tue, 17 Nov 2026 16:30:29 +0000
Message-ID: <478796.r5942299536@nixpkgs.nixlore.dev>
In-Reply-To: <478796@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796#pullrequestreview-5942299536
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR slipped through on my SC term, and now that I'm free, I took another look.

I'm glad to see `sema-unused-def-let` getting turned on. But there are bindings that are unused *on purpose*, so it's quite ready yet I think.

The most prominent of these are guard bindings, which shadow a name so that accidental use blows up loudly. They're "unused" precisely when the code is correct.

Since treefmt runs nixf-diagnose with `--auto-fix`, merging this would ban the pattern going forward. Anyone who adds a guard like this later gets it stripped on their next `treefmt`. As far as I can see, nixf-diagnose doesn't have a per-site suppression. Most of these are related in some way to @NixOS/cuda-maintainers.

I bet we can come up with a way to deal with these that doesn't rely on unused let bindings, though.

There's accidentally skipped tests we should unskip.

A few smaller things I noticed, which I don't think are blocking.
- There are a bunch of leftover empty `let` / `in` blocks plus stray blank lines throughout the patch. It'd be nice to collapse those.

- Some comments are now orphaned and describe nothing.

- There's a typo in the commit subject: "unsused"

---

I do want to merge this though.

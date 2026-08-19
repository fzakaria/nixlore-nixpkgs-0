From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] graalvm-ce: bump versions and fix hash generator
Date: Wed, 19 Aug 2026 20:08:57 +0000
Message-ID: <553693.c5347415001@nixpkgs.nixlore.dev>
In-Reply-To: <553693@nixpkgs.nixlore.dev>
References: <553693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553693#issuecomment-5347415001
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-reviewed the new push (again AI-assisted with Claude Code, verified by hand) — everything checks out. LGTM!

- **API error handling**: `curl -fsS … || die` plus the new `gh_status` cleanly separates "tag doesn't exist" from a rate limit, and the error paths propagate correctly under `set -e`. 👍
- **Release-train switch**: the commit message callout and the updater's "upstream may have switched release trains" warning cover both halves of the concern.
- **Asset matching**: dying on zero *or* multiple matches is stricter than what I suggested and better — a platform can't silently drop out of `meta.platforms`, and the vm-22.3.1 case can't silently pin mismatched JDKs.
- **Hashes**: all four `hashes.nix` files are byte-identical to the push I previously verified against upstream's published checksums, so no re-verification needed.
- **Builds**: green across all three platforms now via nixpkgs-review.

Skipping `.digest` is reasonable given it's absent on older builds. One thing I double-checked out of suspicion: `truffleruby/truffleruby` looks like a typo for `oracle/truffleruby`, but it's correct — the repo moved to its own org and the old path just redirects.

Thanks for the thorough follow-up! I'm not on the graalvm-ce team, so this needs a committer to land — cc @ericdallo @hlolli @glittershark @bennyandresen.

From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Wed, 14 Oct 2026 20:45:31 +0000
Message-ID: <474177.c6178065247@nixpkgs.nixlore.dev>
In-Reply-To: <474177@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#issuecomment-6178065247
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now ready for review. Sorry it has been open so long; it was waiting on a stable PCRE2-only release.

@fliiiix thanks, good catch: it's now on the stable **10.2.0** tag (the rc1 commit promoted unchanged, so the source hash didn't change).

Since the last push:
- Rebased onto current master and squashed to a single commit.
- riscv64 now builds, with two small patches: the upstream libatomic CAS fallback (apache/trafficserver#13571, already on the 10.2.x branch) and a one-line stack-growth-direction fix. `meta.badPlatforms` is gone.
- Tested on real hardware: x86_64, aarch64 natively on a Raspberry Pi 5, and riscv64 on a Banana Pi BPI-F3. On each, ATS reverse-proxied traffic and served cache hits under 8 concurrent clients. Details are in the updated description.
- `nixpkgs-review` passes on x86_64.

@midchildan, as maintainer of the v9 `trafficserver` package, would you be willing to take a look?

🤖 Generated with [Claude Code](https://claude.com/claude-code)

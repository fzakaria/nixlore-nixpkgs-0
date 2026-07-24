From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Fri, 24 Jul 2026 13:11:20 +0000
Message-ID: <537215.c5070207668@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5070207668
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minegameYTB thanks for the force-push — the ayatana/libXtst drop and the arm64 support both look great.

One problem though: eval is now red on all platforms, because `meta.maintainers` references two handles that aren't in `maintainer-list.nix` on this branch:

- `ooonea` — self-add #545005 is approved and just waiting on CI; a rebase here after it merges fixes that half.
- `diwangs` — no self-add PR exists yet (checked master and open PRs today).

Since a red eval also keeps reviewers away (`9.needs: reviewer`), the path that needs only one more push: wait for #545005 to merge, then rebase and drop `diwangs` from `meta.maintainers` for now — re-adding them is a one-liner once their self-add lands. I'll ping here the moment #545005 is in.

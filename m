From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/86] Make staging-next from cherry-picked last staging-next-26.05
Date: Mon, 22 Jun 2026 12:58:25 +0000
Message-ID: <534248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534248
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why?  We can get those security fixes pretty fast, as the whole estimated rebuild work seems to be only a fraction of the usual `staging-next` iteration thanks to 26.05 not diverging from master too much yet.

How?  Basically cherry-picked all non-merge commits introduced during the last staging-next-26.05, with minor manual adjustments.  (some were already applied, some didn't make sense to pick; basically all were cherry-picked from `staging` not long ago, so it wasn't lot of work)

Details:
 - rough upper bound for rebuilds was estimated by [diff](https://github.com/NixOS/nixpkgs/pull/534162#issuecomment-4765836249) against current release-26.05 saying
   > linux 19640, darwin 12070
 - the usual rebuild amount (taken [from the last staging-next](https://github.com/NixOS/nixpkgs/pull/517946#event-25755221731)):
   > linux 80727, darwin 65513

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534248
base-commit: 247e8602b731c057a1b9706740950f0e6f8e61e7

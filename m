From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hyprspace: unstable-2025-09-28 -> unstable-2026-05-28
Date: Thu, 21 May 2026 04:41:47 +0000
Message-ID: <518869.c4504875907@nixpkgs.nixlore.dev>
In-Reply-To: <518869@nixpkgs.nixlore.dev>
References: <518869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518869#issuecomment-4504875907
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, 0.55 broke plugin API compat and upstream hasn't shipped a fix yet. Two open PRs attempting it: KZDKM/Hyprspace#230 (general 0.55 compat) and KZDKM/Hyprspace#231 (startup config reload crash, stacked on top of KZDKM/Hyprspace#230). Author of KZDKM/Hyprspace#231 says they'll rebase if KZDKM/Hyprspace#230 merges first, so KZDKM/Hyprspace#231 is effectively the superset.

Built both against current nixpkgs master, both compile clean. Going with #231 gets us both fixes in one patch.

Options:

1. Carry KZDKM/Hyprspace#231 as a patch here, pinned to a specific commit (not the `pull/N.patch` URL since those move on force-push). Drop it once upstream merges either.
2. Land the bump with `meta.broken = true` + tracking link, unbreak in a follow-up.
3. Hold this PR until upstream lands a fix.

Leaning (1) given the patch is verified and covers both issues. Which do you want?

From: "qqvoil" <qqvoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshot: fix clipboard wipe and notification on cancelled selection
Date: Fri, 30 Oct 2026 11:18:45 +0000
Message-ID: <580220.c6521385900@nixpkgs.nixlore.dev>
In-Reply-To: <580220@nixpkgs.nixlore.dev>
References: <580220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580220#issuecomment-6521385900
X-GitHub-Login: qqvoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @Cryolitia!

 I completely understand the preference to wait for upstream review. However, it's worth noting that the upstream repository (`Gustash/hyprshot`) appears to be largely inactive or dormant:
    - The last commit to `master` was in June 2024 (over two years ago).
    - There are currently 28 open PRs with no activity or maintainer triage.
    - The issue tracking this exact behavior ([#79](https://github.com/Gustash/hyprshot/issues/79)) has been open and unattended since November 2024.

This bug actively causes user data loss by wiping existing clipboard contents whenever region selection is cancelled with `Esc`.

The patch itself is very small and non-invasive: it simply checks whether the geometry string from `slurp` is empty, safely returning early before `grim` or `wl-copy` are invoked.

Given upstream's hiatus and the impact of the bug on desktop UX, would it be reasonable to carry this as a downstream patch in nixpkgs until upstream becomes active again? If upstream merges the PR or cuts a release, we can drop the patch immediately.

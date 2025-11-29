From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: 0.8.1 -> 0.8.2
Date: Sat, 29 Nov 2025 23:53:42 +0000
Message-ID: <466188.r3520875152@nixpkgs.nixlore.dev>
In-Reply-To: <466188@nixpkgs.nixlore.dev>
References: <466188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466188#pullrequestreview-3520875152
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, it's up to the game to load libEGL. We were also previously letting the game load libX11 & libGL until #411974, but that fix was mainly to deal an edge case in minetest, where libGL was dynamically loaded after mangohud was injected.

It may've made sense to hard-code libEGL when it was still using `real_dlopen` (if we encountered a similar edge-case), but now that it's using `eh_find_obj` it wouldn't make sense to hard-code it.

Thanks for updating this @Sewer56!

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>

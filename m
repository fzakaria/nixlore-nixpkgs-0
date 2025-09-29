From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Mon, 29 Sep 2025 15:05:47 +0000
Message-ID: <435082.r3280361746@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#pullrequestreview-3280361746
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This adds a new package set as a variant purely for "better UX". See my comment in https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2827478701 on why I think that this is entirely the wrong idea.

We should not be adding new variants - the whole idea of moving this *into* variants was to eventually get rid of them.

This specific case is just a simple config option. There is literally no useful information encoded (compared to e.g. `pkgsStatic` or `pkgsExtraHardening`). Just flip the config switch and you get the same result. Most importantly this is a **config option that doesn't even change the whole package set**.

This means that a lot of `pkgsUnfree` and `pkgs` are actually the same thing. This is not what package sets are about.

Personally, I think this should be closed, because the idea is just wrong.

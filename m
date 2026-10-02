From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 4.0.19.2979 -> 4.0.20.3014
Date: Fri, 02 Oct 2026 21:38:50 +0000
Message-ID: <565157.c5961893108@nixpkgs.nixlore.dev>
In-Reply-To: <565157@nixpkgs.nixlore.dev>
References: <565157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565157#issuecomment-5961893108
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for re-running. Looks like my earlier interpretation was wrong. Tested out nixpkgs-review-gha myself.

- [`sandbox = relaxed`](https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/37060209746) with `IDENTIFY_STILL_FAILING_PACKAGES=1`: fails on both this PR and main
- [`sandbox = false`](https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/37060214268): passes

So this looks like an existing sandboxing issue on darwin, rather than a regression.

Edit: Seems to be a known, long-standing problem. See #491217

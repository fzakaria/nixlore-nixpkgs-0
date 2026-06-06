From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: test and work around upstream bug#81105
Date: Sat, 06 Jun 2026 17:58:32 +0000
Message-ID: <528764.c4639906184@nixpkgs.nixlore.dev>
In-Reply-To: <528764@nixpkgs.nixlore.dev>
References: <528764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528764#issuecomment-4639906184
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ossible fixes:
1. Fix nothing by code, but rather explain the issue on the Release Notes, informing users that they have to call  `info-initialize` in `early-init.el`
1. Ship a call to `info-initialize` in `site-start.el`, which per the  Emacs 31.0.90 NEWS is now loaded before the user’s `early-init.el`
1. Wrap Emacs with a script that ensures that `INFOPATH` ends with a trailing colon `:`
1. Consider the possibility of updating the generation of `INFOPATH` in NixOS to add the trailing colon `:`
1. Start a flame war on the bug thread and refer to it as "The Colonic Wars". Only as a last resort.
...

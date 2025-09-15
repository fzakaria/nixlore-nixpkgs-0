From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Mon, 15 Sep 2025 16:22:46 +0000
Message-ID: <439074.c3292978028@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3292978028
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this too intrusive for backporting?

the backport can be set on hold, if you want to gather experience? The benefit of CPE's and pURL outweights the low-medium risk.

The security tracker https://discourse.nixos.org/t/nixpkgs-supply-chain-security-project/34345/30 can benefit as well, because once a regular bump of software on master is done (without keeping a CVE in mind and determining "stable needs a fix as well"), nixpkgs stable fix is not triggered automatically.

Example: https://github.com/NixOS/nixpkgs/pull/409300 libarchive was bumped without CVE reference (edit to the PR description was adjusted AFTER additional issue was created ONLY), just by coincidence it was backported as well - which would have been unpatched for some time.

In addition CVE like this https://github.com/NixOS/nixpkgs/issues/411881 were not detected properly, therefore an additional reason for backporting / benefiting today

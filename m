From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify our stance on `nixpkgs-review`
Date: Fri, 18 Jul 2025 15:12:31 +0000
Message-ID: <426408.c3089812074@nixpkgs.nixlore.dev>
In-Reply-To: <426408@nixpkgs.nixlore.dev>
References: <426408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426408#issuecomment-3089812074
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. Most PRs are for leaf packages, where dependencies aren't a concern

Those with rebuilds linux=1 & darwin=1 are indeed fully tested by ofborg. With a bit of waiting, the ofborg results will be enough.

Unfortunately, the rebuild labels are not always 100% reflecting that. Some packages list multiple outputs (for example python packages always list the `.dist` thing, IIRC), so they end up with rebuilds 1-10, instead of 1. But ofborg actually is enough for these.

That being said, even for leaf packages a nixpkgs-review-gha run often has the benefit of testing for more platforms. Especially for contributors early after putting up a PR, it is **not** feasible to wait for ofborg to get an idea whether things build on darwin. If you care about not breaking darwin, you **need** to build on that platform early.

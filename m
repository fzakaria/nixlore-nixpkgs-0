From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/firewall-nftables: add extraInputRulesEarly to enable drop rules
Date: Sun, 17 Aug 2025 13:29:42 +0000
Message-ID: <432491.c3194388423@nixpkgs.nixlore.dev>
In-Reply-To: <432491@nixpkgs.nixlore.dev>
References: <432491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432491#issuecomment-3194388423
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by "getting messy"? For user or for the module? In the module, it should just be a single `extraInputRules = mkOrder 400 [ all existing default rules ];` and then just use `cfg.extraInputRules` to generate the chain, and users can use `mkOrder 300 [ their rules ]` to inject before the default rules?

Commit message of sudo module does mention injecting rules being one of the use case for the change: https://github.com/NixOS/nixpkgs/commit/93011e31bddcd11765eff62defb796cc2d373acb

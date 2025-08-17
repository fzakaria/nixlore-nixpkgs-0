From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/firewall-nftables: add extraInputRulesEarly to enable drop rules
Date: Sun, 17 Aug 2025 13:11:10 +0000
Message-ID: <432491.c3194378473@nixpkgs.nixlore.dev>
In-Reply-To: <432491@nixpkgs.nixlore.dev>
References: <432491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432491#issuecomment-3194378473
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please describe how you would image this be done? The `chain input-allow` chain contains as an expression the generation of `allowed{TCP,UDP}Port{,Range}s`, so there is no earlier injection point prior to that, not even a plain multiline string which you could modify with `mkBefore` or `mkOrder`. One could move the current body of the `input-allow` chain to `extraInputRules`, but then the final ordering would probably not be obvious? But then such rules could just be added using `mkBefore`.

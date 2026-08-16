From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik: update and revamp module
Date: Sun, 16 Aug 2026 23:41:19 +0000
Message-ID: <553100.c5310272182@nixpkgs.nixlore.dev>
In-Reply-To: <553100@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100#issuecomment-5310272182
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please elaborate why you're using those default options which introduce so much evaluation logic (you call it "glue") on the option level instead of having "dumb" options and merge conditionally on the config level?

Don't get me wrong, this is a serious question as I tried to wrap my head around it since the #490985 PR and just don't understand the reason behind it.

To me it feels like it makes things much more complicated than they need to be. And it feels unintuitive to my understanding of options as the declaration- and config as the evaluation-layer.

I think all that glue could be moved to the config layer and it would simplify reading the module code a lot.
Also using the module would be more intuitive, especially because you could drop your converge logic which filters out `{}` (empty attrsets), which is valid traefik syntax and is used in even the most basic examples in their documentation. So "translating" existing traefik config to their nixos module counterpart would be more or less 1:1.

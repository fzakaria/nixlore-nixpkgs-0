From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Modular services `configData` (`etc` subdir)
Date: Tue, 19 Aug 2025 21:12:12 +0000
Message-ID: <435060.c3202239485@nixpkgs.nixlore.dev>
In-Reply-To: <435060@nixpkgs.nixlore.dev>
References: <435060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435060#issuecomment-3202239485
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one interesting point to bring up is that this design is implicitly guiding module authors to craft process args in a very specific way: daemons which require a restart on configuration change will directly include path to the nix store in args, daemons which allow a reload instead will use this new config data mechanism

there is no problem here with finit service manager, for example, because it is very compatible with systemd in that any change to argv will automatically cause a restart... and there is a mechanism like the `reloadTriggers` to force reloads on configuration change 👍

but i wonder if this can have implications on other service managers? 🤔 i am not sure how actionable these points are... just thought i would bring them up as a point of discussion

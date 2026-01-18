From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.beets: use fixed-point arguments
Date: Sun, 18 Jan 2026 11:38:11 +0000
Message-ID: <477084.c3765199723@nixpkgs.nixlore.dev>
In-Reply-To: <477084@nixpkgs.nixlore.dev>
References: <477084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477084#issuecomment-3765199723
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit nervous about the API for overriding plugins: with this PR, it's still impossible to use the (documented) `pluginOverrides` argument to override builtin plugins,

Why not? I just added a test that proves it is possible..

> as well as a whole host of attributes under `passthru.plugins`:

I wouldn't say we wish to make it easy to override them all.

> To me, `enabled`, `overrides`, and `all` seem like reasonable places to put a new plugin, and it's not clear how `base` and `builtins` differ ... I'm not sure what a good solution for cleaning these up would be.
> 
> Perhaps we can just have a single `passthru.plugins` attribute and remove the rest? Not sure.

I agree, it is a remnant from the old implementation. I was thinking of removing them in https://github.com/NixOS/nixpkgs/pull/452540 but I wanted that PR to be easy to review. I'm open to simplify this but this would be a breaking change and I wish to not do that in this PR.

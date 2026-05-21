From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.osenv: init at 1.1.2
Date: Thu, 21 May 2026 14:47:23 +0000
Message-ID: <522382.c4509412181@nixpkgs.nixlore.dev>
In-Reply-To: <522382@nixpkgs.nixlore.dev>
References: <522382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522382#issuecomment-4509412181
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I was curious also why going to such an extent to modify the process env: it doesn't seem something interesting to do, which might be why you can't find such functions. You can modify the globals via _G, or set an env for a thread via jobstart/uv_spawn

I was trying to make a drv built with only lua. Using my [shelua](https://github.com/BirdeeHub/shelua) library. Mostly for fun but if it turned out good, could be cool. That repo offers a runLuaCommand as an extra and I wanted to make it not bad, (because right now it is somewhat cursed)

In order to do that you very often need to set the process env. But you don't really need anything else from luaposix or uv. Maybe chdir.

Maybe I just pull luv in it anyway. IDK.

There is a package named `setenv` on luarocks with 17k downloads that does ONLY setenv on ONLY posix systems, and the next option is `luaposix` or `luv`.

So, I figured there might be a need for a `vim.env` but with a couple more features for more than just my lua drv builder. And as a bonus it works on windows too.

If it is not wanted, that is OK, but figured I would submit it and see if any of yall were looking to use `vim.env` outside of neovim or not.

But yeah, my decision to submit it was basically just based on the observation that it is a better version of another package on luarocks that has 17k downloads.

But I only made it last week so, totally get the decision.

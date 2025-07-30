From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Wed, 30 Jul 2025 02:39:26 +0000
Message-ID: <427001.c3134680942@nixpkgs.nixlore.dev>
In-Reply-To: <427001@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#issuecomment-3134680942
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This entire snippet feels relevant:

As far as I’m aware, you have to explicitly `nixos-container start …` to use an imperatively‐defined container. So you would have to be manually using the tool anyway, at which point you will notice that it’s not there and that it would perhaps be a good idea to check the release notes; it wouldn’t break your server or anything. (I suppose we could also replace it with a stub explaining what’s up. But we’ve shuffled around default packages without that much ceremony before, I think.)

I guess there are two other possibilities:

1. You could `systemd.services."container@foo".wantedBy = [ "multi-user.target" ];` while having the container declared imperatively. So we should probably assert on that.

2. You could, I guess, manually write a declarative service that does `nixos-container start …` (which would itself create another, separate systemd service)…

I feel that avoiding proliferation of `stateVersion`’s issues is probably worth it given the low compatibility risk here, so long as we can prepare an appropriate assertion?

(The `boot.kernelModules` should be automatically loaded as required and `systemd-machined` certainly does not need them to be force‐loaded. It looks like it was added to work around [the hardened profile setting `security.lockKernelModules`](https://github.com/NixOS/nixpkgs/issues/38676), which feels dubious to me… it’s a boot‐time pessimization for *all users*, to work around the profile that breaks stuff setting an option that breaks stuff. Seems like it would be better to support listing allowed modules explicitly rather than disabling auto‐loading and then forcing everything any module could want to be loaded. Or at least that setting should be conditional. But I digress.)

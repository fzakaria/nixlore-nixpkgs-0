From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Thu, 28 Aug 2025 17:53:23 +0000
Message-ID: <437667.c3234422629@nixpkgs.nixlore.dev>
In-Reply-To: <437667@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#issuecomment-3234422629
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks fantastic, and I think this would be a really good addition to the module, however as far as I understand, this doesn't actually address the original issue, that of the `RuntimeDirectory`'s being the same. The default config will still have the issue. Moreover, if you add an assert to prevent instances from sharing the same `RuntimeDirectory`, then the default config of the instances will cause the config to fail. So, either way, you'll have to manually set both `BIND` and `METRICS_BIND` for every instance you have in order to fix it, which I am personally not a fan of, especially since that wasn't required before.

However, I'm not entirely sure how to fix that without causing a silent breaking change for anyone who hard-coded the location of the socket in their nginx config for example. I would hope they were using `config.services.anubis` etc. but we have no way of knowing for sure.

The only few potential options I can think of here are: 

1. Add an option that would change what the default location is (e.g. `instancedRuntime = true`) and have some warnings/asserts based on whatever default setting we set for it
2. Base the defaults off of `system.stateVersion` maybe?
3. Hope nobody is hard-coding the socket location into nginx or the like, and make the silent breaking change anyways
4. Don't change the defaults at all, not addressing the issue (this PR as-is)

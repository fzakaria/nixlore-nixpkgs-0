From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Sat, 05 Dec 2026 10:40:30 +0000
Message-ID: <576051.c7436620520@nixpkgs.nixlore.dev>
In-Reply-To: <576051@nixpkgs.nixlore.dev>
References: <576051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051#issuecomment-7436620520
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am most convinced that this `services.oauth2-proxy-multi` construct is not the way to go about this; at least I am not aware of any other service that has this kind of "parallel" setup?

Hmm, yeah, but I guess there's not many services you want to run multiple instances of on the same host. I think reworking the current module would be cleaner, of course, I just thought I'd first offer the functionality in an entirely non-disruptive way, hence the extra module. :-)

> Without having a clear implementation in mind at this moment, arent [modular services](https://nixos.org/manual/nixos/stable/#modular-services) the "intended" way to solve this? Ideally the current oauth2-proxy module would then use that, but [not sure if that is acceptable yet](https://github.com/NixOS/nixpkgs/blob/master/nixos/README-modular-services.md#relation-to-nixos-modules)

Oh, yeah, that does seem cleaner. But as it is still in development, I'd be hesitant to try and implement that right now. Ultimately, I think it would not behave much differently from this implementation either way.

> Otherwise a more "traditional" solution might be to add something like an `instances` option to the current module. I personally think it would be good if the current module structure would keep working in any case

I found working on top of the current module a bit clunky, as well as configuring oauth2-proxy with it (save for simply doing one big `extraConfig`), compared to this PR's implementation, which is why I landed here in the first place. Personally, I think this specific "traditional" solution might be subpar for that reason. It would still be better than nothing, of course, just not something I specifically would want to work on. But I agree the current module's interface should keep working either way, at least for some time.

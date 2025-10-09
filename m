From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: add option to override timeZone
Date: Thu, 09 Oct 2025 05:51:05 +0000
Message-ID: <443248.r3317314112@nixpkgs.nixlore.dev>
In-Reply-To: <443248@nixpkgs.nixlore.dev>
References: <443248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443248#pullrequestreview-3317314112
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but that's because I assume this is rather uncommon
> 
> This is pretty easy to hit if you're using native NixOS containers as they have a separate config from the host: https://nixos.wiki/wiki/NixOS_Containers

Ah, good point, had not thought about that.

> > I also have no idea how all of this interacts with `TZ_DATA_PATH`.
> 
> I don't really see the problem, the [pinchflat README](https://github.com/kieraneglin/pinchflat) states that `TZ` is not required and defaults to `UTC`, so everything should work normally even if `TZ` is not provided

Then wouldn't defaulting to UTC be the cleaner solution?

I also just realized, the `cfg.timeZone` doesn't really solve the problem: By default neither it nor the global `config.time.timeZone` are set, and you will get the same error as before.

Then you need to set one of those, and what's the reason you can't simply set the global one for the container as well?

Take a look in the nix option search, there's previous few services allowing overriding of the timezone, and for good reason. The usecase for needing to set a *different* timezone in a service than in a host/container seems slim.

In any case: would defaulting to UTC work for you? If not, would setting the container's TZ work?

From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 19:59:29 +0000
Message-ID: <475836.c3735624262@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3735624262
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doing this as a utility function that returns something `serviceConfig`-like-shaped feels very unidiomatic to me. Why not use the NixOS module system for this? e.g. we already have examples like `service.script ` extending to `service.ExecStart = pkgs.writeShellApplication ...`. maybe this also should look like this?.
> 
> ```
> systemd.services.my-service = {
>   credentials.foo = { ..  };
>    credentials.bar = { ... };
> };
> ```
> 
> I'm also not fully following what exactly we're abstracting over here tbh. Maybe I need more examples of what you're trying to abstract over as I feel like this is just giving different names as opposed to abstracting some common pattern?
> 
> I've found the original code much easier to understand than what it's replaced with. The original code is a bit complicated because of it thinking `%d` isn't supported whilst it is; but if we'd clean that part up it becomes very straightforward.

What it's trying to abstract over is producing systemd config fragment from nixos module config fragment, because there are 1,000 other places I want to add the capability for using encrypted credentials and it feels like a fair chunk of code. So IIUC using module output like `systemd.services.my-service = { creds config ... }` can't work, since it needs to be applicable more broadly ... unless you mean a parametric module with something like `systemd.services.${my-service} = { creds config ... }`? But this I think is also not idiomatic? Sorry not sure I'm following correctly there.

> I'm also not fully following what exactly we're abstracting over here tbh. Maybe I need more examples of what you're trying to abstract over as I feel like this is just giving different names as opposed to abstracting some common pattern?

Sure, that's more than fair. I will throw together a few of the follow-up PRs (draft) which I plan to actually use this utility in various other places, then we can have a more concrete discussion about whether it actually pulls its weight in practice. At the very least I'd like to establish a common pattern/idiom for this, but maybe trying to lift it into a lib isn't worthwhile and it'll be an easier sell just to write it and copy-paste it around.

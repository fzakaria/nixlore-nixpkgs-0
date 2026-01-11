From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 13:24:09 +0000
Message-ID: <475836.c3734553344@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3734553344
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this as a utility function that returns something `serviceConfig`-like-shaped feels very unidiomatic to me.    Why not use the NixOS module system for this?  
e.g. we already have examples like `service.script ` extending to `service.ExecStart = pkgs.writeShellApplication ...`.   maybe this also should look like this?.

```
systemd.services.my-service = {
  credentials.foo = { ..  };
   credentials.bar = { ... };
};
```
I'm also not fully following what exactly we're abstracting over here tbh.  Maybe I need more examples of what you're trying to abstract over as I feel like this is just giving different names as opposed to abstracting some common pattern? 

I've found the original code much easier to understand than what it's replaced with. The original code is a bit complicated because of it thinking `%d` isn't supported whilst it is; but if we'd clean that part up it becomes very straightforward.

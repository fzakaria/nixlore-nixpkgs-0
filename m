From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Thu, 29 Jan 2026 15:13:50 +0000
Message-ID: <471684.c3818324028@nixpkgs.nixlore.dev>
In-Reply-To: <471684@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3818324028
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks all good. 👍 Also, great work 🚀 , keep it up!! 👍
> 
> @theobori Sorry for the ping, I think it is ready to be merged, what do you think? 😅

I think it would be a good idea to declare an assertion to check whether the websurfx port and the redis port are identical. Also, at least the port for websurfx should be explicitly added to `networking.firewall.allowedTCPPorts`.

And the code block below can be used.
```nix
redis.servers.websurfx = {
	inherit (cfg.redis) enable port;
};
```

Instead of this below.
```nix
redis.servers.websurfx = {
	enable = cfg.redis.enable;
	port = cfg.redis.port;
};
```
Otherwise it looks good to me. Honestly I don't know that much about websurfx and I don't maintain NixOS modules in nixpkgs.

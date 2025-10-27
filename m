From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Mon, 27 Oct 2025 16:03:46 +0000
Message-ID: <454213.c3452084498@nixpkgs.nixlore.dev>
In-Reply-To: <454213@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#issuecomment-3452084498
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the renewed review @SuperSandro2000 - I'll fix / address the other things later, but have a question about this:

> > - [ ] remove domain option  

> probably still needed

in conjunction with this

> > - [ ] host defaults to 0.0.0.0

> We should probably not touch that at all.

Which I don't really understand. Is your suggestion to do this:

```nix
  services.nginx.virtualHosts."${cfg.domain}" = {
    locations."/" = {
      root = "${cfg.package}";
    };
  };
```

?

That's the only option I see that fits with the quotes above and would require users to specify a domain. That's not convenient (or in-line with other nixpkgs services) if you just want to access the service via ip:port on the local network.

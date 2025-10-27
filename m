From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Mon, 27 Oct 2025 15:50:38 +0000
Message-ID: <454213.c3452027543@nixpkgs.nixlore.dev>
In-Reply-To: <454213@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#issuecomment-3452027543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since bento is a bit different to most web services in nixpkgs in that it is simply a static HTML page (`pkgs.bentopdf` is just a bunch of static files, there's no server binary being produced), my goal was to use nginx to get the behavior most likely expected from users of the service. In my opinion, that is:
> 
> * services is available locally on non-80/443 port
> * firewall is closed
> * SSL is off (this is the only default I have to be adamant about, reasoning below *)
> * opening the firewall makes the service available on that non-80/443 port to the network

There are some other services which only expose a static webpage and then that talks to a backend API or sometimes not even that.

Binding to some local port can easily produce conflicts especially when using common ports like 3000 or 4000. Hence we usually prefer unix sockets when possible. Since we use nginx here and that usually occupies port 80 and 443 and can easily proxy multiple things at once, it should not be a problem using that port, too.

I think a static webpage should probably be served on port 80 per default as otherwise eg: browsers do not find it without adding the port which is annoying.

I think all services except avahi close the firewall per default, so opening it here would be unexpected.

We can leave TLS off per default. We don't transmit sensitive data unlike some other applications where it is expected that they are exposed to the public internet to function properly at all.

> they should either configure an external reverse proxy

The usual way would be to use nginx for that in NixOS. You don't need another external reverse proxy especially when ACME integrates well into nginx.

> configure nginx to proxypass all traffic coming in on 80/443 to port.

That shouldn't be necessary either, as we can just serve the static webpage for a domain on the default ports.

---

> * remove `enableSSL` option

fine for me

> * [ ]  remove `domain` option

probably still needed

> * [ ]  `host` defaults to `0.0.0.0`

We should probably not touch that at all.

> * [ ]  `openFirewall` defaults to false

Can probably be removed.

> * [ ]  `port` defaults to non-80/443

---

I would just leave the default here.

> Ah, addendum: It would have to stay at a hardcoded
> 
> ```nix
> services.nginx.virtualHosts."_" = { 
>   listen = [
>     {
>       addr = cfg.host;
>       port = cfg.port;
>     }
>   ];
>   ...
> };
> ```
> 
> since this just means: "everything directed at `port` is meant for bento". Again, same behavior as any other service in nixpkgs which comes with its own webserver.

Well, no, most other services just use nginx as a webserver and proxy in combination.

From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Thu, 23 Oct 2025 14:54:16 +0000
Message-ID: <454213.c3437469506@nixpkgs.nixlore.dev>
In-Reply-To: <454213@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#issuecomment-3437469506
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thank you for the thorough review! I Applied some of the suggestions, but with some I don't necessarily agree. I think the we need to decide what the "sane default" for this service should be.

Just from your suggestions, the result would be
```nix
domain = "some.example.com";
host = "127.0.0.1";
enableSSL = true;
```

which does not make sense IMO. However, together with this

> This is confusing. If nginx is normally configured it listens on 80 and 443. At least 80 is required for acme to properly work. We should stick to that

I think the issue is that you'd prefer for this to be configured for "public" use out of the box, i.e. serve on port 443, with SSL on. If that is the case, I'd say the above makes sense if `host = "0.0.0.0";` stays the default, since otherwise it's unreachable from other machines and an SSL cert cannot be requested.

Since bento is a bit different to most web services in nixpkgs in that it is simply a static HTML page (`pkgs.bentopdf` is just a bunch of static files, there's no server binary being produced), my goal was to use nginx to get the behavior most likely expected from users of the service. In my opinion, that is:

- services is available locally on non-80/443 port
- firewall is closed
- SSL is off (this is the only default I have to be adamant about, reasoning below \*)
- opening the firewall makes the service available on that non-80/443 port to the network

Actually, let's probably just remove the `domain` and `addSSL` options completely. If users want to expose this service publicly, they should either configure an external reverse proxy, or configure nginx to `proxypass` all traffic coming in on 80/443 to `port`. 

In short, treat the nginx config from this PR as if it was a classic webserver.

Would you accept the following as a resolution:

- [x] remove `enableSSL` option
- [x] remove `domain` option
- [x] `host` defaults to `0.0.0.0`
- [x] `openFirewall` defaults to false
- [x] `port` defaults to non-80/443

and then if users want to expose the service, they handle reverse proxying + SSL the way they usually do?

---

\* Enabling SSL requires additional config of `security.acme`, and enabling it makes no sense if the service doesn't terminate its own SSL connection, which is the case for anyone not hosting this publicly, as well as people hosting it publicly with an external reverse proxy.

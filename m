From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Mon, 17 Aug 2026 16:43:47 +0000
Message-ID: <487367.c5317827415@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5317827415
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When talking about "proxy" we need to be careful what we're actually talking about

Agreed, I generally assume reverse proxies are an external component of the netbird service, and proxy means the netbird-proxy itself.

> Native relay + embedded IdP server (this PR)

Do we need an IdP? I've been running the `netbird-relay` fine (via podman) using using the `NB_AUTH_SECRET`. It doesn't seem to require an IdP.

> Rework the ingress proxy
> Now we can introduce the netbird reverse proxy service feature

Can't we just start with something small? let the netbird-proxy start under systemd, and let users configure their reverse proxies? It could be explained in the markdown. 
Being traefik the netbird's "choice" for reverse-proxies (as proxy only works with it), it feels weird having a mix of many reverse-proxies (`enableNginx`, `enableTraefik`, etc). 

Shouldn't we follow a more single-responsability-principle and focus on netbird only? And start with systemd, and if later it's needed, we can add the modular service, but at least we would have a clear and well-defined interface.

Maybe in the future, if [RFC 189](https://github.com/NixOS/rfcs/pull/189) is ever approved, we'll be able to specify "we need any reverse proxy with x and y features".

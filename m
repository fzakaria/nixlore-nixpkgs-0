From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Sun, 23 Aug 2026 20:51:10 +0000
Message-ID: <487367.c5388394342@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5388394342
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@woile something I also wanted to comment about:

> Can't we just start with something small? let the netbird-proxy start under systemd, and let users configure their reverse proxies? It could be explained in the markdown.
> Being traefik the netbird's "choice" for reverse-proxies (as proxy only works with it), it feels weird having a mix of many reverse-proxies (enableNginx, enableTraefik, etc).
>
> Shouldn't we follow a more single-responsability-principle and focus on netbird only? And start with systemd, and if later it's needed, we can add the modular service, but at least we would have a clear and well-defined interface.
>
> Maybe in the future, if RFC 189 is ever approved, we'll be able to specify "we need any reverse proxy with x and y features".

Could you elaborate how you mean that? My understanding is you would like to first provide all current available netbird packages and a basic module layer and then let the users add the "glue" code like reverse proxy routing, do I understand that correctly?

I agree with "it feels weird having a mix of many reverse-proxies" when using enableX flags. I approached a much more modular architecture than that, interestingly it seems to somewhat being a bit related to what RFC 189 is describing. You define the ingress proxy on the netbird module root level. And each netbird service provides its routing configuration based on the selected ingress proxy.

I'll put up the option interface rendered with https://github.com/NuschtOS/search tomorrow, so it's easier to reason about it.

@JuliusFreudenberger
> I agree, that keeping to that structure (and therefore close to upstream's default deployment) is favorable.

One thing I'm not sure about is if we should follow netbirds direction with the combined binary. Currently we still use their multi-binary setup. But I think it's mentioned less and less in their documentation. So I don't know if they might drop it and we should also switch to their new binary soon, so instead of having different pkgs per service we have just one package.

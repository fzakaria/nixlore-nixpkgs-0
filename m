From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Mon, 24 Aug 2026 09:07:49 +0000
Message-ID: <487367.c5393030797@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5393030797
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > netbirds direction with the combined binary
> 
> do you have examples in the documentation? We should try to be aligned with the docs, so it feels familiar to the users.

In their [0.65 release blog post](https://netbird.io/knowledge-hub/reverse-proxy) they describe it as

> ### Self-Hosted Improvements
> 
> Version 0.65 also introduces a unified NetBird server binary that consolidates multiple services into a single container for self-hosted deployments. This means fewer containers to manage, simpler Docker Compose stacks, and faster setup. If you're running an existing deployment, the quick start script has been updated and we've published a  [migration guide](https://docs.netbird.io/selfhosted/migration/enable-reverse-proxy) to walk you through enabling the reverse proxy on your current installation.
> 
> We've also switched the default reverse proxy in the quick start script from Caddy to Traefik. Traefik is required for the reverse proxy feature because it supports TLS passthrough, which lets the NetBird proxy handle TLS termination directly.

And it's just the default they now use when using their quickstart installation guide.

IIRC in the past they still used the multi-container setup for a [distributed architecture](https://docs.netbird.io/selfhosted/maintenance/scaling/scaling-your-self-hosted-deployment) (running accross multiple servers) / [high-availability](https://docs.netbird.io/selfhosted/maintenance/scaling/high-availability) (commercial license required). But I think they updated their docs now and also use the combined binary there.

So maybe it would be better if we would also add the combined binary as a nix package and use that in each netbird component. Maybe adding it would also be a good start instead of adding the relay first.

BTW: https://github.com/netbirdio/netbird/blob/v0.77.1/infrastructure_files/getting-started.sh is always a good reference to see how things are setup.

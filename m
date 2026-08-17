From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Mon, 17 Aug 2026 11:31:52 +0000
Message-ID: <487367.c5315468276@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5315468276
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I would like to. Hopefully I'll find some time on the next weekend.

When talking about "proxy" we need to be careful what we're actually talking about. Because there are two things that can be called reverse proxy:
1. The reverse proxy that sits before the netbird components (relay, signal, management, dashboard) and routes traffic depending on the Path. In the netbird documentation it's called [External Reverse Proxy](https://docs.netbird.io/selfhosted/external-reverse-proxy). In my upcoming PR I like to call this the "Ingress Proxy", but this may be called differently, if someone has a better name for it.
2. The NetBird reverse proxy service that launched with v0.65.0.

The second one depends on the first one, as it requires traefik as its ingress proxy. (The `External Reverse Proxy` documentation states this in their first info-block as "This is not to be confused with the NetBird reverse proxy service that launched with v0.65.0. The NetBird reverse proxy feature is only compatible with Traefik because it requires TLS passthrough, which Traefik supports natively.")

So actually we need to rework the ingress proxy first, to be able to use traefik and only then can introduce the reverse proxy service. And some people suggested to wait for the traefik refactor in #490985 (or maybe #553100 which might become its successor) before doing it here.

So actually we should implement in the following order:
1. Native relay + embedded IdP server (this PR)
2. Rework the ingress proxy: Currently it only supports nginx, we need to rebuild this to support other reverse proxy software aswell, starting with additional support for traefik
3. Now we can introduce the netbird reverse proxy service feature

I'll tag you as soon as I open the PR.

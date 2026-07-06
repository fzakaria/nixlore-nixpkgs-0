From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: allow overriding default ssh opts via environment
Date: Mon, 06 Jul 2026 14:59:31 +0000
Message-ID: <538973.c4894271506@nixpkgs.nixlore.dev>
In-Reply-To: <538973@nixpkgs.nixlore.dev>
References: <538973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538973#issuecomment-4894271506
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Users who configure their own
> > > connection sharing (to reuse an interactive master and the port
> > > forwards attached to it, e.g. an agent socket forwarded with
> > > RemoteForward) get a second connection per deploy.
> > 
> > I can't see this being a real problem and I would really like to avoid adding more complexity here.
> 
> It is for me, I rely on https://codeberg.org/r-vdp/polkit-stdin-agent and it's super annoying that nixos-rebuild kills the socket forward every time.

So that is the thing, I don't think we need to support every user case, and this is one of the cases that I don't think we should support, at least not automagically because this will be painful to debug.

However I definitely understand your needs, so my proposal: make default `NIX_SSHOPTS` a constant that can be overwritten at build time, and you set it to empty. This shouldn't make the code much more complicated at runtime and will also allow us to support other specific use cases.

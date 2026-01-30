From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Fri, 30 Jan 2026 10:13:27 +0000
Message-ID: <444604.c3822936385@nixpkgs.nixlore.dev>
In-Reply-To: <444604@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#issuecomment-3822936385
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it possible to ask upstream about adding
> 
> sure it is, but asking upstream to fix any nixpkgs regression is not the best way to make nixpkgs more popular. As for me, upstream POV wont ever understand what is the question: it's completely fine when secrets are included in a single json file which is controllable by standard FHS permission, what should they change? and there are more parameters are able to be added this way to peer, https://yggdrasil-network.github.io/configurationref.html like password, sni, etc

It's not the proposed default action. But arguably at least passwords present in config files are a smell, which we now noticed, and that's probably something that should be flagged upstream.
> 
> > It's a bit ugly these end up in the config file at all
> 
> unless we have a private store with proper permission management it's always will be this kind of ugly, sorry. Much modules in my private config are using the same encrypted configFile scheme for exactly this reason.

No, there's plenty of daemons that keep secrets and config files separate, and with this it becomes possible to use things like service credentials to pass these in from various sources.

If you want, you're welcome to send a PR:
 - reintroducing the configFile NixOS option
 - adding assertions to make sure it's mutually exclusive with config
 - extend the yggdrasil test to ensure we cover this and it won't regress
 - update the release notes to reflect these changes
 - use this escape hatch to set it to the path of your imperatively copied config file including secrets

I'd be happy to review such a PR, but I also think flagging it upstream is gonna improve the situation long-term, and worhwhile as well.

From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Tue, 10 Mar 2026 14:07:05 +0000
Message-ID: <498543.c4031648815@nixpkgs.nixlore.dev>
In-Reply-To: <498543@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#issuecomment-4031648815
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a few other things that I feel might be  worth doing (either in this PR or separately):

1. move the rad-system definition from a file-wide let-variable to inside the option `service.radicle.radSystemPackage`, refer to it as `cfg.radSystemPackage`
2. add a new attribute for the node alias (the only part of the config that is mandatory), have it default to what is set in the config (for both ergonomics and backwards-compatibility)
3. support configuring followed nodes:
    - add an optional attrset of alias=nid to be added via `rad follow --alias $alias $nid` before the `radicle-node` service is started
    - similarly, add an optional set of unfollowed nodes
    - add an option to remove all follows that are not explicitly configured (at the moment, it also seems possible to just clean all follows and re-add the wanted ones, but IDK if that may break in the future)

(I'd also like to configure seeded repos similarly to follows, but, since I'm just starting off with radicle, I am not yet sure if that carries unforseen side effects)

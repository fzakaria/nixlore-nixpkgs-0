From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Mon, 01 Sep 2025 11:20:26 +0000
Message-ID: <425923.c3241987191@nixpkgs.nixlore.dev>
In-Reply-To: <425923@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#issuecomment-3241987191
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this, the dichotomy to me seems to be between "convergent" and "declarative" state management. The main difference seems to be about reconcilation, e.g. deleting entries after they've been removed from the declared config.

So if `ensure` is used as a syntactic marker for convergent state management, what should be the marker for declarations?

Going by [GrahamC's comment](https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1355889925), declarative logic describes "what is". Thus, it wouldn't need any syntactic markers at all, instead  you'd write down the configuration in a descriptive style, as if you were writing documentation for an already existing system.

So in this case, this might mean (just spitballing):

```nix
services.lldap.ensureUsers -> services.lldap.bootstrap.users;
...
services.lldap.enforceUsers -> services.lldap.bootstrap.removeUnknownUsers;
...
```
One thing worth thinking about IMO would be `removeUnknownUsers` vs `removeBootstrapIntroducedUsers`, depending on our upstream capabilities here ...

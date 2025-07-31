From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junixsocket{,-native}-common: init at 2.10.1
Date: Thu, 31 Jul 2025 06:26:23 +0000
Message-ID: <427538.c3138708403@nixpkgs.nixlore.dev>
In-Reply-To: <427538@nixpkgs.nixlore.dev>
References: <427538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427538#issuecomment-3138708403
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new packages LGTM, but I don't know about maven packaging. And do we have to unconditionally link them into postgresql_jdbc and keycloak, or can users add these manually to nixos configurations such as `services.keycloak.plugins`?

The rationale behind linking them to `postgresql_jdbc` is that this way, every Nix package that uses `postgresql_jdbc` gains automatically the capability of supporting PostgreSQL connection via Unix sockets. I discussed this in the Matrix channel (with @Infinidoge) where this idea was considered to be a good idea, as in Nix we generally make the default full-featured, if the additional requirements are small enough (and junixsocket is pretty small).

In keycloak, we have the problem that it does not use the `postgresql_jdbc` Nix package, but instead ships its own `postgresql_jdbc` version - and that it is not easy (or even feasible) to replace it.

But apart from that detail, the same rationale is applied here: Yes, we could leave junixsocket out, so everyone would have to add it via the plugins themselves. But I can't think of any sane setup (given that keycloak is a security-relevant application!) where you would run keycloak's database on a different machine than keycloak itself, and hence where you would want to connect it to its database via TCP/IP when you could connect it directly via Unix sockets.

But, both integrations into `postgresql_jdbc` and `keycloak` are just proposals, and hence separate commits. If those are perceived as "too controversial" rather than "sane defaults", we could of course leave them out.

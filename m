From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: create user and group
Date: Thu, 18 Sep 2025 16:13:05 +0000
Message-ID: <442324.c3308356061@nixpkgs.nixlore.dev>
In-Reply-To: <442324@nixpkgs.nixlore.dev>
References: <442324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442324#issuecomment-3308356061
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I'm understanding your summary correctly, but I can think of two kinds of configurations, that are sensible:

1. Dynamic Users + LoadCredentials, as you said
2. Static Users + Externally supplied secret file

For 2., I don't necessarily see the responsibility for creating the static users with the lldap module. Logically, it may just as well belong with whatever secret management is used. Thankfully, NixOS modules are powerful enough to unify either way ...

> 2. Set `services.lldap.user` and/or `services.lldap.group` which would set `systemd.services.lldap.user` and `systemd.services.lldap.group`.
>    Is there even a point in doing this?

Usually I'd hold off on this, until it's needed to synchronize with something else than just the systemd service. The bootstrap script might be a candidate, but I think that doesn't need to run as the lldap user, does it?

External secret management may in fact be a use case.

> 3. Set the options and also corresponding `users.users` and `users.groups`.
>    We would use a file readable by that user or group.

How would this differ from your 2.?

> This feels like a general pattern that could be applied to nixpkgs.

Since NixOS is already married to systemd, I'd definitely focus on LoadCredentials for a general secret management pattern. But I don't have a good overview of initiatives that are being worked on currently.

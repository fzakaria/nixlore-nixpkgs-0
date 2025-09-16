From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: create user and group
Date: Tue, 16 Sep 2025 18:24:27 +0000
Message-ID: <442324.c3299874105@nixpkgs.nixlore.dev>
In-Reply-To: <442324@nixpkgs.nixlore.dev>
References: <442324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442324#issuecomment-3299874105
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, if I understand correctly, we would have:

1. By default, what we have now.
    We would need to use `systemd.services.lldap.LoadCredential` to pass secrets.
2. Set `services.lldap.user` and/or `services.lldap.group` which would set `systemd.services.lldap.user` and `systemd.services.lldap.group`.
    Is there even a point in doing this?
3. Set the options and also corresponding `users.users` and `users.groups`.
    We would use a file readable by that user or group.

This feels like a general pattern that could be applied to nixpkgs.

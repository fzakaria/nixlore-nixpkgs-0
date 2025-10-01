From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/phpfpm: add support for LoadCredential
Date: Wed, 01 Oct 2025 12:15:08 +0000
Message-ID: <442340.c3356037582@nixpkgs.nixlore.dev>
In-Reply-To: <442340@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340#issuecomment-3356037582
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm so we just reinvent systemd credentials...

My initial proposal was close to this, but my updated one is much farther from it, systemd-creds is still doing the heavy lifting here.

> you can't just give the needed ownership to the secrets instead? this is misleading on a couple levels

I could remount with rw and then chown credentials, but it would also affect inodes on the host.
Credentials are always owned by root on the host, even for unit with non-root users.
That's why I ended up with a map-id. I didn't read the systemd code but I would guess it is doing a similar trick.

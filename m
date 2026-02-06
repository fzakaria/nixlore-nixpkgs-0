From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Should the module allow specifying the password salt and instance secret?
Date: Fri, 06 Feb 2026 14:22:38 +0000
Message-ID: <486577.c3860751454@nixpkgs.nixlore.dev>
In-Reply-To: <486577@nixpkgs.nixlore.dev>
References: <486577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486577#issuecomment-3860751454
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not convinced that we should do that. As you mentioned in the upstream PR, this is already persisted in the state (i.e. config.php) when restoring from backup.

At least the password salt should be changeable when not creating the first user by the module anyways, no? I.e. by adding it to `services.nextcloud.secrets`.

Also, we're already having excessive configurability (e.g. `home` and `datadir`) and the only thing that comes out of it is additional support burden for questionable gain.

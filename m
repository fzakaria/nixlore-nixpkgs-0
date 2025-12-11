From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: don't perform postgresql-setup when in standby mode
Date: Thu, 11 Dec 2025 12:32:28 +0000
Message-ID: <469863.c3641709090@nixpkgs.nixlore.dev>
In-Reply-To: <469863@nixpkgs.nixlore.dev>
References: <469863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469863#issuecomment-3641709090
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther don't we need `postgresql-setup` to await for the DB to be writable? I.e. postgresql.service up == at least read-only DB, postgresql.target up == read-write DB (and the target is up when postgresql-setup is "active").

EDIT: reading through the issue I agree that we need a way to turn it off, but the reasoning above was IIRC the main reason why you convinced me to add this service in the first place, so I'd like to retain this property by default :D

From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Tue, 17 Mar 2026 13:00:55 +0000
Message-ID: <450093.c4074786494@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#issuecomment-4074786494
X-GitHub-Login: paulmiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also set the default value for `services.seerr.configDir` depending on `services.jellyseerr.enable`.
Users who have set `config.jellyseerr.enable` will have their state directory stay the same until they choose to migrate to `services.seerr`.
New users (who are setting `services.seerr.enable` directly) won't end up with `/var/lib/jellyseerr/config` just because they have an older state version.
Users who have overwritten the `configDir` option manually (i'm not sure if this includes persistence users) will also keep the same as they had before, and will know to migrate the data manually if they change the option.
We can then pair this with a warning that explains that the migration to `/var/lib/seerr` must be done manually

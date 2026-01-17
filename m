From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: add option to include database CLI tools in PATH
Date: Sat, 17 Jan 2026 20:53:59 +0000
Message-ID: <480768.c3764329342@nixpkgs.nixlore.dev>
In-Reply-To: <480768@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768#issuecomment-3764329342
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The total closure size increase is indeed worrying.
> 
> The kea closure currently stands at ~231 MiB. And while the PostgreSQL closure is a reasonable ~144 MiB the mariadb closure is a whopping ~782 MiB in size. That's stupidly large, because I don't expect many people to actually run a full database, because that's usually only required for big access networks.

Agreed, this is too large. I don't expect many people to use the database functionality either. I was experimenting with it on a small network because a full database is needed to support adding IP reservations through the Kea API.

> I wondered for a moment if we could infer database usage from the configuration, but we allow passing the config as a file, which would be annoying to interact with. But maybe we could still anchor this with an explicit decision in the module.

We probably can do this by creating an explicit module option that defaults to inferring database usage from the settings.

> Yeah, database setups would be something I would want to see tested.

I'll write a test for this.

---

An alternative idea: `kea-admin` is _only_ used for database interactions. What about creating a separate output for `kea-admin` that can be included separately when the aforementioned module option is enabled?

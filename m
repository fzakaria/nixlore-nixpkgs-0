From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: add option to include database CLI tools in PATH
Date: Sat, 17 Jan 2026 15:51:28 +0000
Message-ID: <480768.r3674231722@nixpkgs.nixlore.dev>
In-Reply-To: <480768@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768#pullrequestreview-3674231722
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The total closure size increase is indeed worrying.

The kea closure currently stands at ~231 MiB. And while the PostgreSQL closure is a reasonable ~144 MiB the mariadb closure is a whopping ~782 MiB in size. That's stupidly large, because I don't expect many people to actually run a full database, because that's usually only required for big access networks.

I wondered for a moment if we could infer database usage from the configuration, but we allow passing the config as a file, which would be annoying to interact with. But maybe we could still anchor this with an explicit decision in the module.

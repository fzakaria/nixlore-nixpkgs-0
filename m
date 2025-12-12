From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: don't perform postgresql-setup when in standby mode
Date: Fri, 12 Dec 2025 10:10:45 +0000
Message-ID: <469863.c3645819432@nixpkgs.nixlore.dev>
In-Reply-To: <469863@nixpkgs.nixlore.dev>
References: <469863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469863#issuecomment-3645819432
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now changed it to skip the setup when in standby mode, while still waiting for the database to be queryable, [psql returns exit 2 when it can't connect and 3 when the script gives an error](https://www.postgresql.org/docs/current/app-psql.html#id-1.9.4.21.7)

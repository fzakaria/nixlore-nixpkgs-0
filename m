From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sat, 22 Aug 2026 15:05:28 +0000
Message-ID: <550771.c5381063782@nixpkgs.nixlore.dev>
In-Reply-To: <550771@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#issuecomment-5381063782
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's one case that might cause issues for users without a straightforward fix. If someone uses a non-default location for the SQLite DB, it might be outside of reach for the service, since it's not listed in the `ReadWritePaths`. 
I thought about trying to parse `DATABASE_URL` and extracting the path, but ended up abandoning that idea because I think it's too brittle. 
Should I add an option like `extraReadWritePaths` as an escape hatch? Or maybe document somewhere that adding the DB parent folder to `systemd.services.papra.serviceConfig.ReadWritePaths` might fix the issue?

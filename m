From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Thu, 07 Aug 2025 19:29:27 +0000
Message-ID: <431640.c3165476363@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3165476363
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to do something with local archiving, you'll have to look into running the archive command with sudo, aka allow the postgres user to run the archiving command as the pgbackrest user. This way, the files will be created properly.

But this comes with additional challenges in terms of providing the secrets. This might not matter to you, if it's on the same machine and the backups are not encrypted, though.

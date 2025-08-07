From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Thu, 07 Aug 2025 20:40:41 +0000
Message-ID: <431640.c3165645894@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3165645894
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The desired ownership/permissions is as follows:
> 
> No, `postgres` should _not_ be able to write to `/var/lib/pgbackrest/archive/15-1` itself, because that means it can delete the WAL files as well.

`postgres` is the one that writes that file, of course it can delete it

> If you want to do something with local archiving, you'll have to look into running the archive command with sudo, aka allow the postgres user to run the archiving command as the pgbackrest user.

The `archive_command` runs in the `postgres` process, so allowing `postgres` to become `pgbackrest` during that time even worse security: now any issue with `postgres` can result in deletion of `/var/lib/pgbackrest/backup` too!
The WAL archive is only maintained for recovering the database state between two backups -- a rogue `postgres` instance deleting the files does not mean all is lost. But if you allow `postgres` to use `sudo` to become `pgbackrest`, then that is no longer true.

I'm curious what you think the file permissions should be here, as your response is very confusing to me.

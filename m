From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgbackrest: 2.55.1 -> 2.56.0
Date: Wed, 17 Sep 2025 18:18:05 +0000
Message-ID: <443717.c3304088739@nixpkgs.nixlore.dev>
In-Reply-To: <443717@nixpkgs.nixlore.dev>
References: <443717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443717#issuecomment-3304088739
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh right. Maybe I did not test the latest version - so the current failure would be specific to the path I selected. I think I last tried with something like this:
```nix
        services.pgbackrest.commands.restore.lock-path = config.services.postgresql.dataDir;
```
This worked, but I was unsure whether it was a good idea to put the lock file into the data directory. I don't think it is a good idea.

So I changed it to `/run/postgresql`, but didn't test again. `/tmp/<something>` would certainly work, though.

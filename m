From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Thu, 07 Aug 2025 10:14:45 +0000
Message-ID: <431640.c3163443221@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3163443221
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem of "run postgresql and pgbackrest locally on the same machine and store the pgbackrest repo there as well". This setup has all kinds of permission problems, which are not easy to solve.

But.. they don't need to be solved. Because that kind of setup is quite pointless, isn't it? Backing up to the same machine makes little sense, if you want your backup to protect against anything.

I don't think we should support this scenario explicitly.

Have a look at the two nixosTests in https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/pgbackrest:
- The `posix` test runs `pgbackrest` on a different machine and stores the repo on there, too.
- The `sftp` test runs `pgbackrest` on the same machine, but stores the repo elsewhere.

Both approaches don't run into permission problems, AFAICT.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: postgresql-setup never finishes if database is setup as a standby
Date: Thu, 11 Dec 2025 10:26:04 +0000
Message-ID: <469859.c3641257011@nixpkgs.nixlore.dev>
In-Reply-To: <469859@nixpkgs.nixlore.dev>
References: <469859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469859#issuecomment-3641257011
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can work around this issue by setting `systemd.services.postgresql-setup.enable = false;`

This seems to be close to the correct thing to do, imho. We should never run the postgresql-setup service on a replica.
 
> Another improvement would be to not create the postgresql-setup service when none of the ensure settings are used

That could work as well, yes. Would you like to create a PR?

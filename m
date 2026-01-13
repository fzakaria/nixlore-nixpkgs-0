From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Tue, 13 Jan 2026 07:30:02 +0000
Message-ID: <431640.c3742493386@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3742493386
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that doing the check may be excessive for the remote repositories, but it should be okay for local repositories. How about an option to enable it, but default it to off?

For remote repositories it's not only the check but also the stanza creation. Simple example: You are setting up two NixOS deployed machines, one to run PG, one to store the backups. If you deploy the PG machine before the backup machine, this should not fail on activation, just because the backup machine is not available, yet.

I'll have to ask again, IIRC this was a topic before: Why would a local (as in local-to-PG) pgBackRest repo be useful? What's the point of having backups, if they run on the same machine as your PG service?

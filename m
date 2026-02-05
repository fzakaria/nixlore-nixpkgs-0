From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: not possible to upgrade from postgres 16 to 17 (new default on NixOS 25.11)
Date: Thu, 05 Feb 2026 16:51:23 +0000
Message-ID: <476263.c3854897877@nixpkgs.nixlore.dev>
In-Reply-To: <476263@nixpkgs.nixlore.dev>
References: <476263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476263#issuecomment-3854897877
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skiinganchor I've just run a migration from 16 to 17 which was successful. My steps were:
1. Ensure the 17 database cluster was empty. This involved an initdb as some data had already been written to the new database cluster
2. Search the nix store for the psql 16 executables with ls -l /nix/store | grep postgresql
3. Run pg_upgrade as the postgres user, specifying the old binaries located in step 2, old database and new database.

The only difference between the steps in the documentation and mine were that I didn't run nix build to retrieve the binaries, I used the old ones that hadn't yet been cleaned up by GC.

I think I agree with your point in the initial issue description that the problem is nix garbage collection. It looks like its deleting the old configuration file before you had chance to run the migration so the config file was unavailable. I think this is the desired configuration for the GC because your system configuration no longer used psql 16 so it deleted the config file (along with everything else that wasn't needed).

Do you have anything that is running the garbage collection on nixos-rebuild or on a timer or something? GC shouldn't run unless requested so switching from psql 16 to 17 now and performing the upgrade should keep the binaries and configuration files available in the nix store to be referenced during the migration and the migration should be successful

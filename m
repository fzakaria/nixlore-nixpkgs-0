From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: not possible to upgrade from postgres 16 to 17 (new default on NixOS 25.11)
Date: Mon, 05 Jan 2026 09:31:16 +0000
Message-ID: <476263.c3709613396@nixpkgs.nixlore.dev>
In-Reply-To: <476263@nixpkgs.nixlore.dev>
References: <476263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476263#issuecomment-3709613396
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skiinganchor the reason I'm asking is that the PSQL version, if you don't specify a different package, is set through system.stateVersion so should remain static unless you're not setting system.stateVersion in your config
https://github.com/NixOS/nixpkgs/blob/9af67fcf0751de2bae81807638a45f19db31d44e/nixos/modules/services/databases/postgresql.nix#L660

I haven't had any severe issues with upgrading PSQL. The upgrade process can be a bit fiddly if the new version has already initialised some databases and users.

Have a look through this section of documentation to see if it helps (the NixOS manual is directly linked to the package documentation in nixpkgs so is more up to date):
https://nixos.org/manual/nixos/stable/#module-services-postgres-upgrading

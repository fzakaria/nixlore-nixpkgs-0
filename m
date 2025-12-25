From: "thegu5" <thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-continuwuity: 0.5.0-rc.8.1 -> 0.5.0, nixos/matrix-continuwuity: set TimeoutStartSec to account for database migrations
Date: Thu, 25 Dec 2025 04:31:04 +0000
Message-ID: <473790.c3690854018@nixpkgs.nixlore.dev>
In-Reply-To: <473790@nixpkgs.nixlore.dev>
References: <473790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473790#issuecomment-3690854018
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was skimming the new announcements matrix channel, which has [this advice](https://matrix.to/#/!d7zDZg1Vu5nhkCi50jNfOIObD5fpfGhfl48SZWZek7k/$-gt6H0u5Vee2-RaIFkSdjmm5b5McZABAbEXpab_QO-o?via=continuwuity.org&via=matrix.org&via=mozilla.org) which wasn't on the forgejo release:

> As part of the sync update, there's now a databse migration. Usually this would be transparent, but in this case, it can take a very long time. Please make sure that you do not stop your server while it is migrating as this may lead to data loss or partial migration results. If you are running continuwutiy via systemd, and did not install via one of the first part packages, please edit your systemd unit file and raise the TimeoutStartSec from 4m to 10m. Your server will be unresponsive while the migration is in progress, this is expected.

I've updated the nixos module accordingly

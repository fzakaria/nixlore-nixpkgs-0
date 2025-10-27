From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Mon, 27 Oct 2025 12:20:24 +0000
Message-ID: <455928.c3451002469@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#issuecomment-3451002469
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I tried deploying this on my production instance and found some issues during the migration.
After running for more than 15 minutes, it threw an error at 12% through. Since it is not possible to stop the migration, this permanently breaks the instance unless you restore from a backup or start with an empty database.

For this reason, I think this requires manual attention when upgrading, so I think we should add an `uptime-kuma_2` package instead, similarly to how it's done with NextCloud, and have people migrate manually (with the default based on `stateVersion`).

Marking this as draft meanwhile, will perform these changes in the next few days.

**EDIT** for the future:
I got an SQLITE_CORRUPT error, which I fixed by restoring from a backup and doing this: https://github.com/louislam/uptime-kuma/issues/5281#issuecomment-2451929147
Migration successfully completed after 2 hours for ~50 monitors

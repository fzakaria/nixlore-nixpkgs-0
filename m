From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/transmission: Incomplete download directory not automatically created if `transmission.home` changed
Date: Thu, 11 Sep 2025 02:10:15 +0000
Message-ID: <429011.c3277119191@nixpkgs.nixlore.dev>
In-Reply-To: <429011@nixpkgs.nixlore.dev>
References: <429011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429011#issuecomment-3277119191
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alas, inciting users to store their data out of `/var/lib/transmission` using `services.transmission.home` is an historical design we inherit (likely made at the time by people unaware of `BindPaths=`). This option should be removed, it's causing confusion like this and adding unnecessary complexity to the module.

If you really want to change `home`,
please set `settings.incomplete-dir-enabled` and `settings.incomplete-dir`
they'll be bound to the directories under `/var/lib/transmission` using `BindPaths=`.
They can also be created automatically if you set `downloadDirPermissions` to a non-null value.
Please let us know if this solves your problem so we can close this issue.

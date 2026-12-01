From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/continuwuity: remove user & group options
Date: Tue, 01 Dec 2026 19:35:55 +0000
Message-ID: <591420.c7323074950@nixpkgs.nixlore.dev>
In-Reply-To: <591420@nixpkgs.nixlore.dev>
References: <591420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591420#issuecomment-7323074950
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> iirc we want a static user, otherwise we have to take the performance penalty of chown-ing the database every time the unit is started

systemd doesn't chown the state directory for dynamic users if it doesn't have to. If the directory is owned by a valid and unused dynamic user id, it uses that and doesn't chown anything. If it isn't, systemd used to hash the service name to get a mostly stable uid (and perform collision avoidance if necessary), so that the recursive chowning is almost never necessary. Nowadays, it uses id-mapped mounts if possible, completely removing the need to chown.

See https://0pointer.net/blog/dynamic-users-with-systemd.html for the initial behavior and the [systemd.exec](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#:~:text=colon%20%28%22%3A%22%29%2E-,If,untouched) man page for the id-mapped mounts

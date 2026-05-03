From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Sun, 03 May 2026 14:54:16 +0000
Message-ID: <496820.c4366446086@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4366446086
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL that we could in theory drop `User=openbao` and `Group=openbao` because the unit name `openbao.service` doubles as a valid username.

Quote from https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=

> **DynamicUser=**
> [...]
> If the unit name without the type suffix qualifies as valid user name it is used directly, otherwise a name incorporating a hash of it is used.
> [...]

This can also be verified by running `systemctl show -p User openbao.service` without this PR applied.

I think it is nonetheless fine to be explicit about it, so let's keep it as is. I just did not know this.

Either way, with my `pkgs.openbao` maintainer hat on:
Last call for review, as I intend to merge this tomorrow, unless someone has something to say or needs more time.

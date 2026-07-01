From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-authentication-service: fail read secret file
Date: Wed, 01 Jul 2026 19:31:43 +0000
Message-ID: <537365.c4859382255@nixpkgs.nixlore.dev>
In-Reply-To: <537365@nixpkgs.nixlore.dev>
References: <537365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537365#issuecomment-4859382255
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To quote `systemd.exec(5)`:

> For system services the path may also be referenced as "/run/credentials/UNITNAME"  in cases where no interpolation is possible, e.g. configuration files of software that does not yet support credentials natively.  $CREDENTIALS_DIRECTORY is considered the primary interface to look for credentials, though, since it also works for user services.

So the way I read this it's actually fine.

The other option would be to run envsubst, but without the whole environmentFile dance before just to substitute CREDENTIALS_DIRECTORY, but I'm not sure if it's worth it tbh.

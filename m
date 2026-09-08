From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Tue, 08 Sep 2026 19:17:09 +0000
Message-ID: <554085.c5590505772@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5590505772
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean `libnss_systemd.so`?

Yes, sorry I didn't check the name of the library before I commented since I was excited to finally have a fix.

I don't think the former is the right solution: on non-NixOS systems `account-utils`'s `pwaccessd` needs access to all of the host's nss library paths too.

The per-service solution is also a little unsatisfying, since part of that debugging process was realizing `getent shadow $USER` doesn't work; nscd doesn't handle shadow entries. I think it may be worthwhile to just say "binaries which make nss queries which cannot be handled by nscd must have `/run/current-system/sw/lib` added to their RPATH", and then implement that for the `getent` and `pwaccessd` binaries.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "systemd: drop 0001-Start-device-units-for-uninitialised-encrypted-devic.patch"
Date: Mon, 08 Jun 2026 21:29:07 +0000
Message-ID: <525118.c4653714396@nixpkgs.nixlore.dev>
In-Reply-To: <525118@nixpkgs.nixlore.dev>
References: <525118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4653714396
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur I guess we should retroactively add this to the release notes. noone really was aware this was a legitimate (very race) usecase). It would still help people running into this when migrating to 26.05 now.

@MMesch the udev rule could be racy, upstream is not aware of it either and this is even less likely to stay working.

It's probably safer to migrate to simply using the same passphrase for all partitions. That usecase is known and used by lots of people. If you absolutely want two layers of luks, you can put the keys as a literal file on a filesystem on the encrypted  keyfile volume, as https://github.com/ipetkov/dotfiles/commit/2de353c6d5261d61dcb31f26283dbd7a496b7053 did.

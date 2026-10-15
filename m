From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sable-desktop: init at 2.3.8
Date: Thu, 15 Oct 2026 10:31:36 +0000
Message-ID: <573087.c6190008913@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6190008913
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Both done:
- the executable and the CEF files are now in `$out/libexec/sable`, with only a `makeBinaryWrapper` launcher in `$out/bin`
- you're right about the update script, so it's now `update.sh`: it runs nix-update and then pins CEF to the version in the new Cargo.lock. While testing it I also found that nix-update could never find a stable version, since sable-next only has tags and its nightly tags fill the feed, so the script now takes the newest `v*` tag directly.

Re-tested: login, encrypted messages, voice messages, calls, tray.

From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lean4 is not automatically updated by the nixpkgs bot
Date: Tue, 30 Jun 2026 21:48:40 +0000
Message-ID: <536990.c4848183414@nixpkgs.nixlore.dev>
In-Reply-To: <536990@nixpkgs.nixlore.dev>
References: <536990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536990#issuecomment-4848183414
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, something like `passthru.updateScript = nix-update-script {};` has to be added for that

___

Though it seems like its `mimalloc` and `cadical` have to be kept at a certain version depending on what upstream does, so maybe a slightly more involved `updateScript` is needed or at least a build-time check that the provided versions are what the `src` expects them to be, so that the bot does not accidentally get them out of sync.

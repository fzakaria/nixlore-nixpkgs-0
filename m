From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Tue, 02 Jun 2026 16:25:55 +0000
Message-ID: <487711.c4604463125@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4604463125
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the relaunch thingy failed because when relaunching, electron expects that the first a argument to the binary is `--type=relauncher` and then some extra args and the `---` and then come the actual args that were passed to the relaunch function.

However, since we force the electron binary to have the shim as the first arg, it would fail.
If we made a custom makeWrapper utility where we could specify that the shim should come after `---` or if it doesn't exists, it should come first.

It is too much work honestly. And too prone to breaking.

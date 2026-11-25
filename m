From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu{-primehack}: add update regex to the variants
Date: Wed, 25 Nov 2026 14:10:51 +0000
Message-ID: <593017.c7164879814@nixpkgs.nixlore.dev>
In-Reply-To: <593017@nixpkgs.nixlore.dev>
References: <593017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593017#issuecomment-7164879814
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this account for downgrades that happen every `dolphin` bump? Example: https://github.com/NixOS/nixpkgs/pull/589565

I'm not sure if we can tell `nix-update-script` to account for letters in a tag like how Dolphin does it. Maybe `gitUpdater` instead:

`passthru.updateScript = gitUpdater { allowedVersions = "^[0-9]+[a-z]?$"; };`

For PrimeHack it would be `passthru.updateScript = gitUpdater { allowedVersions = "^1\\.[0-9.]+[a-z]?$"; };`

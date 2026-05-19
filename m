From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Tue, 19 May 2026 13:06:18 +0000
Message-ID: <506089.c4488035554@nixpkgs.nixlore.dev>
In-Reply-To: <506089@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#issuecomment-4488035554
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this again and had to adjust the Krisp handling a bit more

The previous push made this work with the distro/module packaging from #507728,
but after testing the current version (1.0.138) I found that just deploying the
patched `discord_krisp` module is not enough anymore 😔

`discord_voice` also needs to be pointed at the Nix-managed Krisp path, and
Krisp’s own module init needs to be guarded/patched so it does not initialize
twice

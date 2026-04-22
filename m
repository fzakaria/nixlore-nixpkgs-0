From: "novedevo" <novedevo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zellij: 0.43.1 -> 0.44.0
Date: Wed, 22 Apr 2026 20:32:35 +0000
Message-ID: <511674.c4299760397@nixpkgs.nixlore.dev>
In-Reply-To: <511674@nixpkgs.nixlore.dev>
References: <511674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511674#issuecomment-4299760397
X-GitHub-Login: novedevo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks for your maintenance! I think this backport is broken - `zellij` 0.44 requires `rustc` 1.92 or greater, but NixOS 25.11 uses `rustc` 1.91.1. Failing hydra build: https://hydra.nixos.org/build/326746059. The failure is also visible on this PR's OfBorg checks, and it happens on my machine.

Also, may I ask why this update was backported? `zellij` version updates up to the 0.43 -> 0.44 transition are ~always breaking changes, since until 0.44 [there was no client-server contract](https://zellij.dev/news/remote-sessions-windows-cli/#forwards-compatibility). I concede it's something of a grey area, but especially since 0.44 is advertised as a major change, maybe it should wait until NixOS 26.05.

I'm not experienced with the nixpkgs contribution system, but I wanted to raise this since it stops 25.11 users from installing `zellij`. Thank you! :)

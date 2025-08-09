From: "Arcterus" <Arcterus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Sat, 09 Aug 2025 07:53:23 +0000
Message-ID: <430230.c3170470952@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3170470952
X-GitHub-Login: Arcterus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking through the logs on my machine, I realized it was failing to start `niri.service`. I checked the symlink and discovered it was pointing to a nonexistent location in the nix store. Once I recreated the symlink pointing to the actual service file in the nix store, Niri started without issue (at least afaict, I just fixed it).

@Apollo-sudo767 after attempting to log in, try switching to a tty and running `journalctl | tail -n 1000 | grep niri` and see what it spits out.

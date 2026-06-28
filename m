From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sun, 28 Jun 2026 20:56:30 +0000
Message-ID: <532842.c4827369795@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4827369795
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's what it says on the tin: symlinkJoin produces outputs that are the joined contents of each derivation symlinked into one derivation. In this case, we would use this with one derivation, and then in post unlink the symlink for lore or loreserver as appropriate to mask it out. As for why not, well, for one thing because now you have a derivation that is symlinks instead of files. It's basically impossible to prove that this has no unwanted side effects. I call it a hack because you're really just leaching off the intended use case of symlinkJoin, to join multiple derivations together, in order to do something different, in this case actually splitting them.

You can manually do copies instead, which is certainly less likely to produce side effects, but it produces copies which wastes space when you build, around 100 MiB right now I think.

Meanwhile the reason why I don't like doing things like this in Nixpkgs is because it doesn't really make *that* much sense. Nix is very powerful and exposes basically anything you could want to modify. I do some symlinkJoin hacks in my own Nix config, for example. If what you were most sensitive to was `$PATH` pollution, then this is what I would recommend, especially if you *are* using Hydra cache and thus probably won't be paying the tax to build it anyways. If not you can obviously override the flags to only build what you want, although it doesn't seem to save much trouble atm.

So that's my thoughts. I'm still somewhat ambivalent, but a little hesitant to change it. If we had more opinions, especially from people with more nixpkgs/Rust experience than me, it might help. Maybe worth a forum thread?

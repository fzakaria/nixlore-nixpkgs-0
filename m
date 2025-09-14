From: "benjumanji" <benjumanji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 14 Sep 2025 17:50:05 +0000
Message-ID: <442886.c3289719798@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#issuecomment-3289719798
X-GitHub-Login: benjumanji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your example isn't valid syntax but whatever, I'll assume you meant

Yes, my bad. That is what I meant.

> But sources is already in scope due to the earlier binding, so you could write

Ok, but that implies now that everything in my npins that exposes a module needs to be enumerated right there in one file. This is pretty crappy. I have 23 pins in my system setup, and it is far more preferable to

1. import the sources once and expose them via `specialArgs`
2. to have small modules with a well-defined scope that deal with both doing the import, and setting attendant options for that import. It's anti-modular to force every import into one file, or alternatively, force splitting the import and the usage of the import across two files, with one of those files being a file that has to grow with no bound because _all_ the modules need to imported there.

Aside: the commit you link is instructive. The motivation was to allow for `modulesPath`, which has the explicit goal of allowing imports from the nixos modules collections without knowing the root path. Which is effectively what I am doing. I don't want every file to have to know where it is relative to `./npins`. I don't want to have put all the imports into a single file. That's arbitrary and doesn't scale well to larger more interesting configurations.

It's also not the commit I was thinking of. I was actually thinking of [this](https://github.com/NixOS/nixpkgs/commit/57ccd736bb7afb52f44ea9b6fb8357e4bf591d7e) which also has an interesting motivation in the commit msg: "export a function for building nixos systems". There are tons of flake configs with `inputs` passed as special args because it's useful.

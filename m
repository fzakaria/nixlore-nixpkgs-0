From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Wed, 06 May 2026 21:24:00 +0000
Message-ID: <516854.c4392291657@nixpkgs.nixlore.dev>
In-Reply-To: <516854@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#issuecomment-4392291657
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW he is 1 of the few people who has starred the repo

I wrote it a while back, and then I ran into some issues with the luarocks builder when I went to submit it here.

https://github.com/NixOS/nixpkgs/pull/448444

^ I opened a PR about it actually

But it seemingly has stalled, and I figured I may as well go ahead and do the derivation manually instead of using buildLuarocksPackage. Results in a lighter closure too, so I am not unhappy about the decision.

It is not a life-changing package, but it is quite nice for reading a config file where you have default values and want to parse the file, and covers the whole TOML spec. I wrote it mostly as a C learning project, I had heard the lua C api was nice but never truly made proper use of it myself before writing it. But the implementation is complete and efficient, and implements all the toml table rules, which are quite complicated to implement in lua, as lua tables are much more free than toml tables are.

The main drawback of the package is you would not use it for a tool like a package manager that has an add command that adds to an existing file without removing comments or messing with the format of it. It is solely for parsing and emitting whole files. But for that usecase, it is quite nice, very light, and very fast, and has the feature where you can read into an existing table.

I did at one point get about halfway through adding an edit interface for it for that purpose, and I still have it in a private repo, but I think it will be a long time until I get to that, if I ever do, and as it is it is still useful.

Theres only 2 other big alternatives in lua for toml parsing, 1 is made by mrjkb, toml-edit, and it is rust lua bindings for a rust package of the same name, it is a bit slower and doesn't have the feature of reading into a table directly, but can edit without destroying comments, and the other is lua-only implementation which is much slower still and also incomplete.

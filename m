From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: add versions
Date: Mon, 13 Oct 2025 17:09:58 +0000
Message-ID: <450373.c3398372452@nixpkgs.nixlore.dev>
In-Reply-To: <450373@nixpkgs.nixlore.dev>
References: <450373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450373#issuecomment-3398372452
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MayNiklas could someone please take a look? I tested all added versions, it works and runs a server, i can connect and play without any problems

I'm going to take a look at it this evening 👍
One thing I've noticed:
https://github.com/NixOS/nixpkgs/blob/520d5f68b270a4c4a5a42ccb776741481843a7ff/pkgs/games/papermc/update.py#L34
This script is used for automatically update the package.
Since you manually added older versions, the script is not aware of them -> they would be removed once someone runs the script again.
-> we should update the script.

Also: in some setups, it would make sense, to refer to older versions using an overlay / custom package.
Having too many older versions, makes it harder for maintainers to check for incompatibilities.
Especially with NixOS, it's really easy to have a custom package for an older version within a configuration.

I'm unsure about the added versions in particular and if we should add them upstream.
1.7.10 for example is over 10 years old.

I'm not saying I don't like the idea!
I'm just unsure, how big the demand is for those versions and I'm trying to avoid having too many versions in nixpkgs.

What do you think?
How would you deal with that?

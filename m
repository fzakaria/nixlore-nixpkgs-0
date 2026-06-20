From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-cycles-full: Init at 1.10.1.
Date: Sat, 20 Jun 2026 19:11:08 +0000
Message-ID: <533684.c4759720363@nixpkgs.nixlore.dev>
In-Reply-To: <533684@nixpkgs.nixlore.dev>
References: <533684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533684#issuecomment-4759720363
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm not super sure I like this. Various concerns:

* We already have a package for tidal--this uses that plus some other stuff (superdirt, etc.) and makes a (more) coherent environment out of it...but I'm not sure that's right.
* Figuring out a version or a license for this is weird, since it's more of a composition of packages.
* I wonder if this would be happier as a thing under `programs.tidal-cycles` or similar.
* I/Claude used the flake mentioned in the Discourse as a reference, and while I've done testing of the results I've never handled packaging for Haskell stuff in nixpkgs before so I don't know if this is optimal.

If anybody wants to kick the tires, check the PR out. You'll need to run both `superdirt-start` (to get the sound server up) and *then* (in a different shell) `tidal-cycles`. From inside the `tidal-cycles` REPL, you can sanity check it with `d1 $ sound "bd sn"`, which will make a sort of slow alternating drum sound.

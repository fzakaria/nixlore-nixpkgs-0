From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Tue, 21 Jul 2026 15:16:10 +0000
Message-ID: <542443.rc3623362231@nixpkgs.nixlore.dev>
In-Reply-To: <542443.rc3615081640@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.rc3615081640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3623362231
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/functions.nix b/pkgs/by-name/ka/kalamine/functions.nix

The two functions are now separated. I've looked into `extendMkDerivation`, it looks like overcomplicated for what I'm trying to achieve with these two functions. Sure, in the end, these are derivation builders, but first and foremost, these are shorthands/boilerplate reduction for the common use case (which is `fromLayout`, `fromDir` is a second-tier function, I'm not even sure it should be exposed). They are not meant for people to build general derivations; if so they wish, they should use the setup hook.

My goal with writing these functions was that precisely that people would not have to write full derivations, bash, or anything more than one line. The TOML files that `kalamine` uses have some metadata that can be used to populate some derivation fields; otherwise a `pkgs.runCommand` could do the trick as much, but some metadata would be lost (and would take at least three lines).

Again, this is a niche case, a nice thing to have, probably overengineered, I highly doubt any `nixpkgs` package will ever depend on it, this is exclusively for convenience.

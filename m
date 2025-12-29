From: "eightballocto" <eightballocto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: error when processing prints
Date: Mon, 29 Dec 2025 17:59:58 +0000
Message-ID: <440634.c3697152936@nixpkgs.nixlore.dev>
In-Reply-To: <440634@nixpkgs.nixlore.dev>
References: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634#issuecomment-3697152936
X-GitHub-Login: eightballocto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing as this issue is still open, I believe I've pinpointed what's actually going on here. I'm surprised nobody caught this sooner, honestly.

In [line 23 of canon-cups-ufr2](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/ca/canon-cups-ufr2/package.nix#L23) the dependency is specified as `libxml2` when it should be `libxml2_13`. The two packages were "split" after breaking changes were implemented to address critical security issues in the main `libxml2` package. The only reason why I really know this is because I had encountered the exact same error on Arch Linux and they had addressed this issue in a similar manner.

Unfortunately, I'm unable to really submit a PR since I currently lack a proper dev environment, but I believe this is the pain point here and it also explains why previous generations from other users in this thread work.

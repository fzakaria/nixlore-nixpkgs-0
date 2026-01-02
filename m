From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idea: Split moreutils into separate packages
Date: Fri, 02 Jan 2026 16:36:33 +0000
Message-ID: <469882.c3705740617@nixpkgs.nixlore.dev>
In-Reply-To: <469882@nixpkgs.nixlore.dev>
References: <469882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469882#issuecomment-3705740617
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See draft MR above. I tried to copy the approach of `pkgs/by-name/bi/bind/package.nix`, but I'm not familiar with this pattern, and during `fixupPhase` the following happens:

> Running phase: fixupPhase
> Moving /nix/store/a4n5pskldxnwlfc0hw432nkslb2lwrqj-moreutils-0.70-chronic/share/man to /nix/store/hdizpgzihkmcs1vm61xylkfcz0ca4nz9-moreutils-0.70/share/man
> Removing empty /nix/store/a4n5pskldxnwlfc0hw432nkslb2lwrqj-moreutils-0.70-chronic/share/ and (possibly) its parents
> Moving /nix/store/xdsasfskddncl4s91zpm8xp3mr33fi0y-moreutils-0.70-combine/share/man to /nix/store/hdizpgzihkmcs1vm61xylkfcz0ca4nz9-moreutils-0.70/share/man
> mv: cannot overwrite '/nix/store/hdizpgzihkmcs1vm61xylkfcz0ca4nz9-moreutils-0.70/share/man/man1': Directory not empty

That is, because the first output's `share/man` is already in the `$out` directory, the second output's `share/man` collides with it.

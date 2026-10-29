From: "tylerstyle" <tylerstyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: install bundled themes
Date: Thu, 29 Oct 2026 16:01:15 +0000
Message-ID: <578820.c6501750057@nixpkgs.nixlore.dev>
In-Reply-To: <578820@nixpkgs.nixlore.dev>
References: <578820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578820#issuecomment-6501750057
X-GitHub-Login: tylerstyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing, and good catch! iamb only looks for themes in `$XDG_DATA_DIRS/iamb/themes` and `~/.config/iamb/themes`, and nothing put the package's `share` on `XDG_DATA_DIRS`:

- nix-shell / nixpkgs-review shells don't add it;
- on macOS `XDG_DATA_DIRS` is usually unset, so iamb falls back to `/usr/local/share:/usr/share`;
- NixOS profiles don't even link it, since `share/iamb` isn't in `environment.pathsToLink`.

The package now wraps `iamb` to append `$out/share` to `XDG_DATA_DIRS`, like `kibi` does for its syntax files.

Since #579015 already bumped iamb to 0.13.1, I rebased onto master. The PR is now a single commit that installs the themes and adds the wrapper, which also takes care of the squash, and I retitled it.

Tested on x86_64-linux with `theme = "ayu-dark"` in `config.toml`. Without the wrapper, iamb stops with `Could not find the "ayu-dark" theme`. With it, the theme loads both with `XDG_DATA_DIRS` unset and with a NixOS session's `XDG_DATA_DIRS`. The same list feeds `:theme` completion.

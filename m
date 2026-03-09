From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/radicle: cannot interact with running radicle-node service
Date: Mon, 09 Mar 2026 19:38:33 +0000
Message-ID: <498293.c4026272915@nixpkgs.nixlore.dev>
In-Reply-To: <498293@nixpkgs.nixlore.dev>
References: <498293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498293#issuecomment-4026272915
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS provides the `rad-system` helper to run `rad` into the `RootDirectory=` of `radicle-node.service`:
https://github.com/NixOS/nixpkgs/blob/0b161956946456cf0acda431e7c97298bf929cdf/nixos/modules/services/misc/radicle.nix#L18-L28

I should have mentioned this in the documentation sorry.
Note that with the upcoming `systemd` v258, this wrapper will likely be dropped in favor of:
```
systemd-analyze unit-shell radicle-node.service rad …
```

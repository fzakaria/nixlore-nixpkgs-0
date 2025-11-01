From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Sat, 01 Nov 2025 11:14:18 +0000
Message-ID: <456065.c3476250570@nixpkgs.nixlore.dev>
In-Reply-To: <456065@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#issuecomment-3476250570
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removal of the `emacsPackages` alias should be reverted since all emacs packages will show up as `emacsPackages.<foo>` in search.nixos.org. This is due to limitations in how the indexer works, it can't really be told to index a passthru attribute of a derivation at the moment. C.f.:

https://github.com/NixOS/nixpkgs/blob/829cffc1d3fa143ef301b45e0466a72694e7aa10/pkgs/top-level/packages-config.nix#L18-L20

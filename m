From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine: 10.0->11.0 and wine-staging: 10.20->11.1
Date: Mon, 02 Feb 2026 23:24:36 +0000
Message-ID: <484145.c3837789374@nixpkgs.nixlore.dev>
In-Reply-To: <484145@nixpkgs.nixlore.dev>
References: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145#issuecomment-3837789374
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can avoid adding new aliases for the deprecated versions, and just move the existing deprecated definitions into `aliases.nix`.

But we would still get errors from this since it would break all the packages currently depending on 32-bit WINE. We need to move those packages to use `wineWow64Packages` instead. This needs to be noted as a breaking change in the release notes: the update will break the 32-bit `WINEPREFIX`es currently in use by these programs. WINE doesn't offer any way to convert them to 64-bit, so I think users will have to just remove them. They could be recreated as 64-bit prefixes automatically, but users will lose everything from the old prefix unless they recreate it manually.

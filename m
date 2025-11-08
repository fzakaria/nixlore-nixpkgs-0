From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Sat, 08 Nov 2025 12:00:24 +0000
Message-ID: <456065.c3506482113@nixpkgs.nixlore.dev>
In-Reply-To: <456065@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#issuecomment-3506482113
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Am I wrong to assume that aliases that don't warn[1](#user-content-fn-1-d05d29591627a2c08e05ec591cad6921) are implicitly _not_ deprecated (yet)?
> 
> They'd already not be available for users running with `allowAliases = false`. They're already not referenced inside nixpkgs. The intent to deprecate has been made very clear by putting them into `aliases.nix`. We can consider them deprecated.

Hm, I'd always considered that `aliases.nix` includes both deprecated and non-deprecated aliases. A possible example being `emacsPackages`, mentioned above.

To me, gating something behind `allowAliases` means it can't be used internally, but can be used by out-of-tree users. If it implied deprecation, I would expect the option to be named `allowDeprecated`. And I would expect more thought to be put into warnings.

I've always treated `allowAliases` as an internal feature, meant to ensure that nixpkgs itself doesn't accidentally use aliases. Not something that end-users should typically enable.

If I wanted to add a second name for something, I would use `aliases.nix` even if I didn't want the alternative name to be considered deprecated -- unless the alternative name needed to be used internally within nixpkgs, of course. Perhaps this is incorrect?

> very early draft is in #442066.

Thanks, I'll take a look when I have time ❤️

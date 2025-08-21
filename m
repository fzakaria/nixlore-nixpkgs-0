From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn: 3.14.29 -> 3.14.34
Date: Thu, 21 Aug 2025 08:46:28 +0000
Message-ID: <427151.c3209589877@nixpkgs.nixlore.dev>
In-Reply-To: <427151@nixpkgs.nixlore.dev>
References: <427151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427151#issuecomment-3209589877
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it allowed for an `updateScript` to update several packages at once / could it be joined into one update PR?

I didn't find a direct answer in [the relevant contributing docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates), but it does indicate that the script must not create its own commits.
So something for grouping multiple updates in a single PR would have to be managed by the update infra with `meta` attributes and such, and I see no trace of that either. It seems that a single update per `updateScript` is the way to go for now.

> `ivpn-ui`: It looks like it mistook its own PRs as already updating ivpn-ui? No idea why though.
> 
> https://r.ryantm.com/log/ivpn-ui/2025-08-18.log

Strange
- https://github.com/nix-community/nixpkgs-update/issues/486

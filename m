From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kmymoney
Date: Fri, 20 Nov 2026 00:48:05 +0000
Message-ID: <590671.c7026763430@nixpkgs.nixlore.dev>
In-Reply-To: <590671@nixpkgs.nixlore.dev>
References: <590671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590671#issuecomment-7026763430
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failure comes from kmymoney -> woob -> python-jose. python-jose was marked insecure in https://github.com/NixOS/nixpkgs/pull/584106 (see https://github.com/NixOS/nixpkgs/issues/583046), and it's basically abandoned upstream with open unfixed vulns (https://github.com/mpdavis/python-jose/issues/398, https://github.com/mpdavis/python-jose/issues/414, https://github.com/mpdavis/python-jose/issues/413), so fixing it isn't viable.

exactly:

* KMyMoney depends on python3.pkgs.woob https://github.com/NixOS/nixpkgs/blob/53e00222afedf4743a0deedec07bb2b39db3dbd9/pkgs/by-name/km/kmymoney/package.nix#L89
* python3.pkgs.woob depends on python-jose https://github.com/NixOS/nixpkgs/blob/53e00222afedf4743a0deedec07bb2b39db3dbd9/pkgs/development/python-modules/woob/default.nix#L48
* python-jose …
  * … was marked unsecure in #584106
  * … has no maintainer in nixpkgs https://github.com/NixOS/nixpkgs/blob/d25b81d22b9a1473f446e16f8c5f15238dfdcd28/pkgs/development/python-modules/python-jose/default.nix#L69
  * … is no longer maintained upstream https://github.com/mpdavis/python-jose/issues/425#issuecomment-6278500694

> woob also looks abandoned (last release 3.7, 29 oct 2024)

Huh, I wasn't yet aware of that. Should we make KMyMoney upstream aware of that?

> its core never uses jose, only two bank modules do, just to read unverified claims

Does KMyMoney use those bank modules?

> so i'm swapping it for pyjwt in woob. builds fine here, will open a pr.

Thanks! ❤️

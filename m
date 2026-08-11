From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools: set licenses
Date: Tue, 11 Aug 2026 19:51:28 +0000
Message-ID: <550609.rc3761222168@nixpkgs.nixlore.dev>
In-Reply-To: <550609.r4909788401@nixpkgs.nixlore.dev>
References: <550609@nixpkgs.nixlore.dev> <550609.r4909788401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550609#discussion_r3761222168
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
> @@ -95,7 +95,7 @@ mkAppleDerivation {
>  
>    meta = {
>      description = "Advanced commands package for Darwin";
> -    license = [
> +    license = lib.licenses.AND [
>        lib.licenses.apsl10
>        lib.licenses.apsl20
>      ];

I'm not sure that these are the right licenses in the first place.
- cap_mkdb references the "NEXTSTEP software license", which I'm not sure what to make of ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/cap_mkdb/cap_mkdb.c#L7-L8))
  - the documentation does use the original BSD license ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/cap_mkdb/cap_mkdb.1#L1-L33))
- finger uses BSD-3 ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/finger/finger.c#L1-L33))
- gencat uses something resembling the ISC license, but with a weird copyright clause ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/gencat/gencat.c#L2-L20))
- genwrap uses the Apple PSL 1.0 ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/genwrap/genwrap.c#L1-L23))
- last uses BSD-3 ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/last/last.c#L1-L31))
- locale doesn't specify a license ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/locale/locale.cc))
- localedef is BSD-2 ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/localedef/README#L6-L8))
- lsvfs is public domain ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/lsvfs/lsvfs.c#L4))
- pkill is BSD-2 with a NetBSD modification ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/pkill/pkill.c#L3-L33))
  - the SPDX says this isn't substantively different from BSD-2 (https://spdx.org/licenses/BSD-2-Clause-NetBSD.html)[https://spdx.org/licenses/BSD-2-Clause-NetBSD.html]
- ps uses the original UC Berkeley version of the BSD ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/ps/ps.h#L1-L35))
- stty is BSD-3 ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/stty/stty.c#L1-L28))
- tabs uses BSD-2 with a FreeBSD modification ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/tabs/tabs.c#L1-L27))
  - for us, this is basically `bsd2WithViews`
- tabs is BSD-3 ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/tty/tty.c#L1-L30))
- whois is BSD-3 ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/whois/whois.c#L1-L30))

That totals to `apple-psl10`, `bsd2`, `bsd3`, `bsdOriginalUC`, `isc`, and `publicDomain`.  I'm not even sure about the ISC one because it's similar, but adds an important (and restrictive part).  I thought that maybe these licenses just applied to *all* open-source Apple projects, but the Apple PSL 2.0 specifies ([source](https://opensource.apple.com/apsl/)):
>This License applies to any program or other work which Apple Inc. ("Apple") makes publicly available and which contains a notice placed by Apple identifying such program or work as "Original Code" and stating that it is subject to the terms of this Apple Public Source License version 2.0 ("License").

I'd love to be wrong here, but I don't see anything about restricting to just these two licenses.

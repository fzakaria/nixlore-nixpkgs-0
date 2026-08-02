From: "7591yj" <7591yj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome: 50.2 -> 50.3
Date: Sun, 02 Aug 2026 07:09:44 +0000
Message-ID: <543345.c5156116303@nixpkgs.nixlore.dev>
In-Reply-To: <543345@nixpkgs.nixlore.dev>
References: <543345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543345#issuecomment-5156116303
X-GitHub-Login: 7591yj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for being late!

> Shouldn't we keep the newest version of a package without a version suffix and then keep older versions separately?

`gexiv2` introduced an API-breaking change between 0.14.6 and 0.16.0. Updating the unsuffixed `gexiv2` attribute directly could therefore break downstream packages that still expect 0.14, which is why the new version was added separately as `gexiv2_0_16`. The relevant PR is #501263 .

I assume `glibmm`/`glibmm_2_68` and `pangomm`/`pangomm_2_48` have been handled similarly.

As far as I know, Nixpkgs does not require the unsuffixed attribute to point to the newest version. That said, I agree that this naming pattern can be confusing, and it might be worth making versions and default aliases more consistent.

I am still a relatively new maintainer though, so input from @NixOS/gnome would be greatly helpful. Thanks in advance.

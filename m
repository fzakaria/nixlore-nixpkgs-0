From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Wed, 18 Feb 2026 02:29:53 +0000
Message-ID: <491267.c3918149617@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3918149617
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, from the #anidb IRC channel on synirc:

> \<zeromind> there some stuff that needs to be prepared internally to not cause issues in anidb; checking whether the audio/video codec strings returned by the new version are mapped properly to the avaiable codecs etc
> \<zeromind> it's a jump of ~4 years of mediainfolib, things have changed; need to check before unleashing it, to not cause it potentially requesting changes for a few hundred thousand files

Sounds like some deeper investigation / testing may be needed here since it seems like your shim doesn't include adaptations for these codec strings etc. (In general it sounds like the pre-release versions are not ready for general use.) For now I'm going to mark this unapproved again since it sounds like uptaking this new version before such issues are sorted out could cause bad data to get sent to AniDB, causing problems for the site.

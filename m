From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Wed, 02 Dec 2026 03:44:59 +0000
Message-ID: <571896.c7334200348@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-7334200348
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ilkecan and @thunze. I dropped the CEF 156 bump from this PR so it only makes `withAngleLibs` work. The bump moves to a follow-up PR together with readest and the question of which supported branch to ship.

Changes since the last push:

* The `withAngleLibs` default now comes from `finalAttrs.version`. Packages that switch CEF through `overrideAttrs` get the right default (karere in #592630 and dorion in #579758).
* The cutoff stays at 152. The default cef-binary is still 151.x here and its output stays the same as on master.
* Rebased onto current master. The obs-studio commit now says OBS is on CEF 7871.

Updated the PR description with the tests and all.

I also took out the `update.sh` change that picks the highest stable version instead of the first one in `index.json`. I can bring it back here if its preferred in this PR, personally I think it goes well with the bump follow-up PR _(happy to make)_.

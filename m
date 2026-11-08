From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anki-mac-helper: fix build and add update script
Date: Sun, 08 Nov 2026 15:14:01 +0000
Message-ID: <584031.c6723199959@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031#issuecomment-6723199959
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the sorta ideal way to keep these versions correct would be to have an updateScript for anki which parses out the pyproject version and checks it's still up-to-date over here too, since that matches how I think most version numbers in nixpkgs get updated, and that would reduce the chance of it getting out of sync.

Actually now that I think about it, it might be possible to have the Anki update script update the helper as well using something like `_experimental-update-script-combinators.sequence`? I can take a look into that since it'd be the best of both imo, in that the Mac helper won't break and we can respect the upstream version.

I was worried that this might stop maintainers who aren't committers from being able to merge with the bot, but as long as the approver maintains both packages it should be fine

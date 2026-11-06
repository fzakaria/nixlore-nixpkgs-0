From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Fri, 06 Nov 2026 08:53:14 +0000
Message-ID: <511890.c6681039819@nixpkgs.nixlore.dev>
In-Reply-To: <511890@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#issuecomment-6681039819
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so there's some more work to get this working... Basically 2026.10.0 is a full rewrite and there's plenty to change according to the upgrade notes:
https://github.com/cryptpad/cryptpad/blob/main/CHANGELOG.md#upgrade-notes

- (not in upgrade notes) maxWorkers was changed to a dict, and using null in our defaults makes cryptpad crash looking up maxWorkers["core"] and whatsnot; we need to update our options or can just remove the setting for now to continue
- some settings moved to a new config file, `$CRYPTPAD_CONFIG_INFRA` ; the upgrade notes says we can keep our config.js but it wants to listen to port 3001 which I didn't set so I'm assuming that doesn't work quite as intended or some new default is here...
- reverse proxy settings need updating, maybe? we're no longer using advanced settings afaik so it might just work but I'm pretty sure I'll need to fix something on my home setup so will need checking...
- (also not in upgrade notes..) I noticed blockDailyCheck setting was removed, need to check if there's a new way of setting it as I doubt they removed version check...

Ran out of time for today, will continue as time permits, but even if we get the tests to run I think this warrants some more checks of that everything works as expected ...

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maestral-gui: v1.9.4 thinks it is v1.9.3 and wants to update
Date: Sat, 16 Aug 2025 14:37:31 +0000
Message-ID: <433048.c3193711375@nixpkgs.nixlore.dev>
In-Reply-To: <433048@nixpkgs.nixlore.dev>
References: <433048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433048#issuecomment-3193711375
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, toggling that checkbox [uses the absolute path of the executable and put that into the `.desktop` file](https://github.com/samschott/maestral-qt/blob/bec356ea1ba0fbc22c646cdf0ad5f10a3370a8fc/src/maestral_qt/autostart.py#L29-L33), but there already seems to be a clause based on `FROZEN` that puts just the command name instead. This constant comes from [maestral itself](https://github.com/samschott/maestral/blob/d6ee9806df7188e9e8ad550ec09bd90a63f242c8/src/maestral/constants.py#L28), which is apparently based on some Python packaging thing which I don't know anything about. Maybe @peterhoeg or @natsukium have an opinion on whether we could/should patch this in nixpkgs?

In your case, as long as you don't toggle the checkbox the file with your modifications should stick around even after updates in nixpkgs.

From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland2: init at 1.0.1
Date: Wed, 11 Mar 2026 15:41:32 +0000
Message-ID: <497342.c4040130763@nixpkgs.nixlore.dev>
In-Reply-To: <497342@nixpkgs.nixlore.dev>
References: <497342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4040130763
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's a known bug with pre 595 drivers. The priorities were flipped the other way. Hence when in 590 driver, egl-wayland2 was actually prefixed with 99 rather than the correct 09. I wonder if installing it to both prefix 09, and also prefix 100 or something would get around this.

You know, I _did_ look at the 590 driver bundle, saw this, and glossed over it for some reason. :man_facepalming: 

Good catch!

I'd be loath to add extra config files just in case it screws with priority in >=595 releases (or future ICDs even), but maybe this gets handled in the module itself, now that @ccicnce113424 is proposing having ICDs being auto-managed by the module itself, so similar to https://github.com/NixOS/nixpkgs/pull/498612/changes#diff-28ea4da3a9a595f8bd1a37a555c229f998f3a11b0715ebc5842ba266384eba73R407-R410. Thoughts? @ccicnce113424 do you mind adding something there for this?

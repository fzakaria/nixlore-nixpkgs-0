From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: use `-fmacro-prefix-map` to scrub `__FILE__` references
Date: Thu, 31 Jul 2025 19:17:23 +0000
Message-ID: <429880.c3141086048@nixpkgs.nixlore.dev>
In-Reply-To: <429880@nixpkgs.nixlore.dev>
References: <429880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429880#issuecomment-3141086048
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are approximately $2^{106}$ store hashes consisting entirely of digits, out of the total space of $2^{160}$, for which the GCC patch throws away information. Thiis gives a probability of less than $2^{-53}$ that any given randomly‐generated store hash will have information thrown away, which is small, but far from zero – consider how worried people would be about collisions if we were using 54‐bit hashes.

The GCC patch originally had the same mapping used here and in the rest of Nixpkgs, before you added the usually‐invertible mapping in 9cb36140078d3f461bcc8267d10f8a4a3d9d85b8 to prevent it from mangling debug information. But that was due to a bug which was fixed in be41f86a80f9d6e5910ce153057560cb672a2b83, so it seems to me that the motivation for the mapping in the GCC patch is no longer relevant, and the approach in this PR avoids any issues with debug information in the first place.

In the absence of an actually‐invertible mapping scheme and a use case, I don’t see a reason to put even more time into this, increase the complexity of the code, and diverge from the scheme used in the rest of Nixpkgs. If you can come up with a good scheme, I’d suggest implementing it in one central location so that everything that wishes to scrub store paths can benefit from it, but I don’t immediately see one that wouldn’t involve silly things like Unicode lookalikes. The lack of any way to override the naive reference scanning was unfortunately rejected upstream by Nix as intended behaviour, so this kind of thing is always going to be somewhat painful.

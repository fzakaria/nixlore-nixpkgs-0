From: "ivant" <ivant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: install Darwin resources into Contents/Resources
Date: Mon, 12 Oct 2026 03:25:36 +0000
Message-ID: <566097.c6117183859@nixpkgs.nixlore.dev>
In-Reply-To: <566097@nixpkgs.nixlore.dev>
References: <566097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566097#issuecomment-6117183859
X-GitHub-Login: ivant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xyven1 My understanding, based on the brief look when I investigated the problem, was that the files had been originally placed in the wrong place. I don't have an immediate Apple documentation reference to justify that, but should be possible to find the details if you are really interested.

As for `cp` vs `ln -s`: good question, but I'm not sure what the right answer is. `cp` was kept since `postInstall` had been using `cp` previously. There is a theoretical possibility of MacOS rejecting the app for not being "self-contained" (or something similar) if we use `ln -s`, but I don't know if that's a real thing or just my overly cautious imagination. Can be tested pretty easily, though I'd prefer not to, since getting through another round of reviews for that might take too much time without any significant benefit.

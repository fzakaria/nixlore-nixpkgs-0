From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add Language setting
Date: Tue, 13 Jan 2026 19:16:51 +0000
Message-ID: <479753.c3746014003@nixpkgs.nixlore.dev>
In-Reply-To: <479753@nixpkgs.nixlore.dev>
References: <479753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479753#issuecomment-3746014003
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be a lot nicer and prettier to have the option of an override in the signal-desktop package itself, though. Plus maintaining this should honestly be no effort and I'd be happy to take care of that should any issues arise.

Such option could be added to basically any package that supports multiple languages, I don't see why Signal is special.

As it's currently written, the override also requires the end user to rebuild the asar file which is wasteful. We would have to split the recipe into `signal-desktop-unwrapped` and the wrapper so that users with this override could benefit from cache.

In my opinion, this is too niche and there are other solutions that more easily scale beyond a single package. I'm opposed to this change but if others think it's useful then I won't block this.

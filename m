From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nomacs
Date: Wed, 26 Aug 2026 19:15:53 +0000
Message-ID: <556142.c5429958697@nixpkgs.nixlore.dev>
In-Reply-To: <556142@nixpkgs.nixlore.dev>
References: <556142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556142#issuecomment-5429958697
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, due to the eval fail hydra is not building it anymore, those are builds from before it was introduced.

I'm a bit confused why it suddenly broke though, `git blame pkgs/kde/lib/mk-kde-derivation.nix` tells me this:

`5b3bd93bab9c4 (K900                 2024-09-20 08:54:48 +0300 165)     platforms = lib.platforms.linux ++ lib.platforms.freebsd;`

I'm quite confused where the eval fail is actually coming from right now. I'm not sure if we should make kimageformats optional though, but if you could try and test I'm open to that. I don't have any darwin machines to test on.

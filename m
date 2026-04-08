From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Wed, 08 Apr 2026 05:06:56 +0000
Message-ID: <428824.c4203968574@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4203968574
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to clarify: regressions here are just 1024 sized ones, a few were merged quickly before we realized 1024 wasn't in there so that isn't ideal

BUT
pixmaps > 1024 is only a regression for programs that support the incorrect path, it was already broken before depending on what program was using the icons 
so really it's just making something that was already wrong more obvious, these same icons were already broken given a different environment. I'd argue that patching is fine because it works around the lack of system-wide pixmaps that other distros get that we can't have because of nix stuff.

fyi Hythera, this HAS been implemented in #497432, which I'd like to upstream but I don't have time for new PRs right now because work has just picked up again and I'm slammed. It's basically a copy-paste of the 512 section, anyone feel free to deal with upstream if someone is faster than me.

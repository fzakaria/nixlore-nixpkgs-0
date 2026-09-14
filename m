From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: remove refs to LLVM static libs that bloated closure
Date: Mon, 14 Sep 2026 00:09:28 +0000
Message-ID: <562660.c5657257507@nixpkgs.nixlore.dev>
In-Reply-To: <562660@nixpkgs.nixlore.dev>
References: <562660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562660#issuecomment-5657257507
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to split into shared/static. Shared would be better, (with pkgsStatic.bcc still being static) but LLVM needs its static libs to live in .dev and not .lib or that leaves us with the large closure size this tries to fix.

Right, perhaps llvm closures can be reworked somehow but that does sound like more work...

I think at this point prioritizing this closure size or prioritizing the whole store size with llvm installed is more of a project decision than a maintainer decision, so happy to defer to whoever knows about it -- would you be kind enough to bring it up on discourse or somewhere it can get attention perhaps?

Ideally I'd see something like:
- this patch as a stopgap (it's definitely not worse than what we currently have, so I have no reason to block it)
- fiddle with llvm until everyone's happy
- remove this patch and switch to dynamic linking
as a way forward, but that implies someone has time to work on llvm, and I sure don't...

(BTW moving the .a out would only reduce the closure size by about 350MB (so 1.7GB -> 1.55GB from dynamic linking bcc -> 1.2GB from not keeping llvm .a around), I'm not sure this is good enough for you)

> added disallowedReferences

Thanks

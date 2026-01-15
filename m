From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Thu, 15 Jan 2026 23:12:09 +0000
Message-ID: <473846.c3757323462@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3757323462
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking back at the code -- srcbot diffs FODs based on drvPath not outPath. I think the drvPath changes even for FODs that changed but don't touch $out. 

Of course this is not perfect, but I'd claim it's 90%. If the intermediate attribute (that is a FOD) (.src, .fetchedMavenDeps, etc) of a drv is itself not actually a FOD, then srcbot doesn't work right now. It will just blindly rebuild the attribute anyway. And similarly since I hardcode the common FOD names right now, it might also miss FODs that are not these common names. But this hits the common case that happens most of the time cuz most of the time the FODs use standardized names. I think we might actually be able to do something more clever here using `outputHash`, but I haven't tried.

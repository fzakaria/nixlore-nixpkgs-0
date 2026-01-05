From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: webcord
Date: Mon, 05 Jan 2026 22:23:52 +0000
Message-ID: <476071.c3712293793@nixpkgs.nixlore.dev>
In-Reply-To: <476071@nixpkgs.nixlore.dev>
References: <476071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476071#issuecomment-3712293793
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Even if I empty the hash it will produce the same hash, but then setting the hash again produces this error.

I suspect whats happening here is that the newer NodeJS version (presumably?) pulls in a new dependency through some chain of events. So the reason it magically stops working is because under certain circumstances a new dependency gets pulled by a newer NodeJS version. The package lock hash thus doesn't really change (afterall, the hash is from upstream), but its just that the lockfile is now effectively outdated.

Either the lockfile gets updated upstream, or NodeJS gets pinned to a package specific version

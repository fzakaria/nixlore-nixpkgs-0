From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 12 Nov 2025 17:07:19 +0000
Message-ID: <460892.c3522993620@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3522993620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd not be comfortable packaging this with a lockfile in-tree, can this wait for the new deno tooling so that it can use deno.lock?

yt-dlp is a package which requires frequent and in time updates to be useful and also needs to be backported to stable. I already tested the current commits on stable and they work there. If adding deno tooling would only require 5 days to be merged, then I still calculate with multiple issues getting opened in that timeframe requesting an update for the package. I would like to resolve this before that is happening. #326003 seems to require lots of work and it does not look to me that it will be ready immediately and I do not want to pressure work when we may not truly need it.

Lets look on how ejs uses the js eco system. They have pinned exact versions in their package.json file (https://github.com/yt-dlp/ejs/blob/main/package.json#L10-L13) which is great for us as the lock file can't change much about the relevant packages, no updates are possible there. Also they advertise npm in the build script (https://github.com/yt-dlp/ejs/blob/main/hatch_build.py#L21-L26) so it is at least partly supported. We don't have great deno or bun support (yet) in nixpkgs, so we are using the 3rd best choice we have but it is something upstream allows us. The patch we are applying us purely on us, as we replace npm install with the npm config hook.

Also I am the maintainer of yt-dlp already and I am willing to also take the maintainership of that new python dependency as well as I see it to be very little work to maintain other than making sure to also update it when yt-dlp bumps its requirements. 

> But the main objection to adding a huge lockfile is that such lockfiles tend to bloat the nixpkgs tarballs and affect everyone

~~We can fix that by dropping all the dev dependencies. Then the lock file is smaller than 1KB.~~

We at least need rollup to build the bundle...

> and puts an extra maintenance burden for every single update.

Leave that a problem for me to solve. I will likely add an update script with the next update.

> I am also still getting the same error.

Ahh, I think I forgot to re-add the postPatch to the fetcher and since I have the FOD already generated it stayed the same.

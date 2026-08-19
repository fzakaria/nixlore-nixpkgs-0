From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pokemmo-installer: broken / outdated
Date: Wed, 19 Aug 2026 16:25:49 +0000
Message-ID: <554057.c5344997919@nixpkgs.nixlore.dev>
In-Reply-To: <554057@nixpkgs.nixlore.dev>
References: <554057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554057#issuecomment-5344997919
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this @cethien! I've been making sure every once in a while that the game still runs, but I haven't been actively playing it, so I didn't catch this.

> issue is, the launcher seems to just run a gtk window and downloads some assets + the binary which he tries to launch, which causes the error with the dynamically linked binarys

Hmm worst case scenario, maybe now we'll have to use something like `buildFHSEnv`. It does look like the binary it's trying to launch is a bundled version of the game with GraalVM Runtime Environment 25.0.4+7.

I wonder if we could hook in our own version of JRE instead somehow? If not we can always fallback on `buildFHSEnv`.

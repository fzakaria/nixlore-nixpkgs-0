From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 07 Jan 2026 07:27:06 +0000
Message-ID: <470517.c3717647095@nixpkgs.nixlore.dev>
In-Reply-To: <470517@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#issuecomment-3717647095
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to exclude the FODs from your cache so we can make sure that the reproducibility is sane by having all of the users build it? 

There are not included in the cache. The final package is though. Based on past experience there are plenty users that do not use the cache as for most packages the build time is not that high. The ci that updates hashes doesn't write to cache and the second one that verify the build will reproduce - this works ensures fod hashes that are generally not reproducible, it also catched Plattform-depending hashes in the past.

Now the only thing that this doesn't help with is if the api doesn't give us immutable data over time.

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Thu, 04 Dec 2025 15:17:57 +0000
Message-ID: <467550.c3612752191@nixpkgs.nixlore.dev>
In-Reply-To: <467550@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#issuecomment-3612752191
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 2. Added `platforms = lib.platforms.linux` to `http2-tls` since tls_2_1_12 doesn't build on darwin
> 
> Sorry, I still don't understand why we're restricting the platform at all, especially when it's only a _dependency_ that's failing to build. That's not how `meta.platforms` is used in Nixpkgs. We should either just ignore that failure or fix `tls` on darwin or mark `tls` as broken on darwin (but we're lacking the infrastructure to the latter in automated fashion for haskell packages, so I'd rather not).

So if I understand correctly you're fine if we let it not build on darwin?

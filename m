From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graphest: use static libs from this package set
Date: Thu, 19 Nov 2026 03:08:37 +0000
Message-ID: <590091.c6998473110@nixpkgs.nixlore.dev>
In-Reply-To: <590091@nixpkgs.nixlore.dev>
References: <590091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590091#issuecomment-6998473110
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't the default value of withStatic be stdenv.hostPlatform.isStatic?

That doesn't matter much since pkgsStatic will add the flags regardless of what we pass. I can make it the default, but it is basically a no-op.

> Effectively it should be the same as using pkgsStatic.

Main difference is that it will not link to musl, which is good because mixing libcs is very bad.

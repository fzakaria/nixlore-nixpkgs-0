From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Wed, 04 Mar 2026 16:09:08 +0000
Message-ID: <461756.c3998532753@nixpkgs.nixlore.dev>
In-Reply-To: <461756@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#issuecomment-3998532753
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building 2.2.8 with `-d:release` and `-d:nativeStackTrace` is causing this. This is still the case if you build the bootstrapped nim from source using `sh build.sh` (which we should be doing anyways, but that's unrelated). 

I tested this in a container and ran into the same issue so it's not `nix`-specific.

Removing `-d:nativeStackTrace` would resolve the build issue (but I assume it was added for a reason).  

the `useGnuReadline` and  `nativeStackTrace` flags were seemingly added in 2017 and have stuck around, but I don't know if we need or should use either of them:  4e0a5e7602bd437e5c6be3f2405f49bfb3ff4f5a

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Wed, 10 Sep 2025 16:07:50 +0000
Message-ID: <439314.c3275609650@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3275609650
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the GHC issue is relating to conflicts with it passing `-no-pie` too. I think you are right that we are sufficiently embarrassingly behind the curve here that everyone has already figured it out, and that if we do need to pass `-no-pie` it will be easy and probably won’t be for anything important.

Not sure if you want to keep this drafted for now, but I would be comfortable moving forward with this. I’m okay splitting out the deprecation of the hardening flag, but I think we should do it soon after we merge this, since a non‐functioning hardening flag is pretty confusing, even if it’s harmless in this case.

I’ve asked @alyssais to check if there are any Musl‐relevant considerations here, since there are a few packages that set `lib.optional stdenv.hostPlatform.isStatic "pie"` or `lib.optional stdenv.hostPlatform.isMusl "pie"`. Other than that I think this should be ready to go.

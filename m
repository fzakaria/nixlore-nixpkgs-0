From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: fix static build
Date: Mon, 03 Nov 2025 12:06:06 +0000
Message-ID: <458084.c3480195642@nixpkgs.nixlore.dev>
In-Reply-To: <458084@nixpkgs.nixlore.dev>
References: <458084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458084#issuecomment-3480195642
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @wolfgangwalther as CI maintainer & nixpkgs team member: I think moving this back out of by-name is reasonable here: there's some more involved logic about which stdenv to use going on and instead of having the "correct" `stdenv` in the package definition, you'll now have to work with `stdenv'` (whcih was applied inconsistently from the beginning) or multiple `let`/`in`. This is the second fixup since moving to by-name.

To me, by-name has always been the 80% solution, i.e. good enough for the vast majority of all packages, but not all. And how this is going, it's an indication that this is part of the 20% actually.

So what I'm trying to get at is, I'd like to request an exception from the "no moving back rule".

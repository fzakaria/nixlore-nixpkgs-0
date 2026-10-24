From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libpng12: drop
Date: Sat, 24 Oct 2026 18:05:43 +0000
Message-ID: <577920.c6387699541@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920#issuecomment-6387699541
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the pain here is appimages will always succeed to build as nix package (because we just repackage), but whether they actually *run* is impossible to test because it is way too many for those. And just because a build succeeds doesn't mean the apps will find all the symbols they need.

I am also somewhat worried about teensyduino, i am fairly sure it does need `libpng12`, but it was already broken (i can't seem to find it on hydra though, and as of a few weeks ago still [seems to have built](https://github.com/NixOS/nixpkgs/pull/559210#issuecomment-5515011016), so the failure is recent).

The unfree software here is hard/impossible to truly test/understand, but it *should* be fine.

I did some basic testing and source reading on the open source stuff, i am confident with that part at least.

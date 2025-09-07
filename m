From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: not pulled from cache using nixos-unstable instead of nixpks-unstable
Date: Sun, 07 Sep 2025 10:06:51 +0000
Message-ID: <440352.c3263638922@nixpkgs.nixlore.dev>
In-Reply-To: <440352@nixpkgs.nixlore.dev>
References: <440352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440352#issuecomment-3263638922
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working as intended. `nixos-unstable` is the channel for the NixOS GNU/_Linux_ distribution. As such, the channel advances with no regard to Darwin builds finishing or being done at all. `nixpkgs-unstable`, on the other hand, does include Darwin builds and would not advance if LLVM isn't in cache.

A situation like you are experiencing is relatively rare in practice since `nixos-unstable` usually advances slower than `nixpkgs-unstable`, so Darwin builds are often already finished on the commit it ends up advancing to. However, this is not guaranteed so that updates reach users via their appropriate channel as fast as possible: Darwin users are not blocked on NixOS test failures and NixOS users aren't impacted by critical Darwin build failures.

All posted build failures in this are probably related to resource exhaustion (i.e. OOM killer).

You can observe the progress of channel advancement on <https://status.nixos.org/> where you'll see that `nixpkgs-unstable` is lagging behind — because we're waiting on Darwin builds to finish for recent commits of nixpkgs. This situation should be resolved in the next 1-2 days.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Mon, 02 Feb 2026 19:30:48 +0000
Message-ID: <444217.c3837185216@nixpkgs.nixlore.dev>
In-Reply-To: <444217@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#issuecomment-3837185216
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it :) and damn it was a hard one! A certain merge conflict I fixed in the past in `./pkgs/build-support/node/prefetch-npm-deps/src/parse/lock.rs`, produced a `lock.rs.orig` file. This file is not cleaned here:

https://github.com/NixOS/nixpkgs/blob/16eb40954f5f5f3137e821187d3d1f7258000219/pkgs/build-support/node/prefetch-npm-deps/default.nix#L23-L31

And eventually the `prefetch-npm-deps` is changing the derivation path of `electron`...

I didn't clean that `.orig` file, because I ignore these files in `~/.config/git/ignore`.

From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] types: Fix path.check for cleanSourceWith output
Date: Tue, 03 Sep 2019 01:14:25 +0000
Message-ID: <64691.c527268176@nixpkgs.nixlore.dev>
In-Reply-To: <64691@nixpkgs.nixlore.dev>
References: <64691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64691#issuecomment-527268176
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toString x` is what `path.check` does now.  The problem with `toString x` and `x.outPath` is that they force everything that is not yet filtered to be copied to the store.  The second call to `cleanSourceWith` still works correctly, but it is too late to prevent the files we are filtering from being copied to the store by `path.check`.

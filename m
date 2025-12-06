From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Sat, 06 Dec 2025 03:33:24 +0000
Message-ID: <444337.rc2594480086@nixpkgs.nixlore.dev>
In-Reply-To: <444337.patch.b5b7dd616506@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev> <444337.patch.b5b7dd616506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#discussion_r2594480086
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix

Given the changes above, this line only succeeds by coincidence: "ar" is a substring of "Darwin".

I think, in order to make the functionality more explicit, the stuff with `Make.llvm.static` should be conditioned on `!stdenv.isDarwin`. I also see some warnings for the use of `--replace`: hopefully it would be possible to then change those to `--replace-fail`?

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Tue, 03 Nov 2026 16:48:26 +0000
Message-ID: <546052.c6610017303@nixpkgs.nixlore.dev>
In-Reply-To: <546052@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#issuecomment-6610017303
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed three commits on top.

https://github.com/NixOS/nixpkgs/pull/546052/commits/4540aff9c59135e33107c8cd351d19e1d13a0032 -- with `_internalCallByNamePackageFile` gone, an empty `pkgs/by-name/xx/foo/` -- which is usually one holding only untracked files -- broke build.nix again. This is #338227. It now finds those entries itself and masks them with an overlay, so normal evals don't pay for the check.

https://github.com/NixOS/nixpkgs/pull/546052/commits/6011ce26d19a5d2c02afe4c751177e37b2b3c4c7 -- I dropped the `result == { }` check. It only skipped empty shard directories, and those already produced `{ }`. It never caught the empty package directory case.

https://github.com/NixOS/nixpkgs/pull/546052/commits/b6b6e6c981220e56c17f9f206733b32acac7faac -- I made `packageFiles` use one `listToAttrs` instead of `mergeAttrsList`. The previous impl copied each of the ~22k entries about ten times. For a hello eval, that reduces `gc.totalBytes` by 2.8% and peak RSS by 1.8 MiB, with the wall time unchanged.

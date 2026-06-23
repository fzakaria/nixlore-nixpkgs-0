From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_8: 8.1.1 -> 8.1.2
Date: Tue, 23 Jun 2026 14:31:52 +0000
Message-ID: <534374.c4780303329@nixpkgs.nixlore.dev>
In-Reply-To: <534374@nixpkgs.nixlore.dev>
References: <534374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534374#issuecomment-4780303329
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd need to re-familiarize myself with `eval`'s [comparison](https://github.com/NixOS/nixpkgs/blob/master/ci/eval/compare/default.nix) and [maintainer filtering](https://github.com/NixOS/nixpkgs/blob/master/ci/eval/compare/maintainers.nix).

The comparison [artifact](https://github.com/NixOS/nixpkgs/actions/runs/27983821124?pr=534374#artifacts) found 15041 changed packages and no relevant maintainers, but the comparison logs [also show](https://github.com/NixOS/nixpkgs/actions/runs/27983821124/job/82821771848?pr=534374#step:8:145):

> This PR touches 1 files
> File `pkgs/development/libraries/ffmpeg/default.nix` is unowned

IIRC, files outside of by-name need to be owned by [`ci/OWNERS`](https://github.com/NixOS/nixpkgs/blob/master/ci/OWNERS), because we cannot assume a file->package relationship outside of by-name. But I could be misremembering something or missing some detail.

From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: 1.0.12 -> 1.0.20
Date: Fri, 22 Aug 2025 22:21:55 +0000
Message-ID: <435763.rc2294857452@nixpkgs.nixlore.dev>
In-Reply-To: <435763.rc2294828973@nixpkgs.nixlore.dev>
References: <435763@nixpkgs.nixlore.dev> <435763.rc2294828973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435763#discussion_r2294857452
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -11,8 +11,8 @@
>    protobuf,
>    rustc,
>    rustPlatform,
> -  pkgs, # zstd hidden by python3Packages.zstd
>    openssl,
> +  zstd-c,

Dotlambda was fairly adamant about doing it this way in other PRs. I suspect that pulling `pkgs` into the closure is more expensive than this way (just as `with lib;` was deprecated for the expense of including all of `lib` for a couple of items).

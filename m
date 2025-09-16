From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/top-level/metrics.nix: tidy, speed up, and document what's happening in this file
Date: Tue, 16 Sep 2025 12:15:09 +0000
Message-ID: <442477.rc2352290753@nixpkgs.nixlore.dev>
In-Reply-To: <442477.rc2347247115@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev> <442477.rc2347247115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477#discussion_r2352290753
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
> @@ -1,25 +1,35 @@
> [...]
> +    pkgs.time
> +    pkgs.jq
> +  ];
> +
> +  # see https://github.com/NixOS/nixpkgs/issues/52436
> +  #requiredSystemFeatures = [ "benchmark" ]; # dedicated `t2a` machine, by @vcunat
> +
> +  unpackPhase = ''

`unpack` is load-bearing (without it, `mkDerivation` complains about there being no `src` or `srcs` set.)

I picked `install` because it's landing all the files in `$out`.

I agree with your sense of what the phases are doing as "configuring" and "building". I've pushed a patch at the end to implement that.

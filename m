From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 20:50:02 +0000
Message-ID: <514876.rc3204603130@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3197361275@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3197361275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3204603130
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  preConfigure = "autoconf";
> +
> +  configureFlags = [
> +    "--program-prefix=${programPrefix}"
> +  ];
> +
> +  enableParallelBuilding = true;
> +

I misread this earlier as being for a `checkPhase`.  An `installCheckPhase` is a little tricky.  The issues are that every program either:
- accepts a `--help` option
- can be called with no arguments to get a `usage` string

The issue is that most of the first type of program expect input from `STDIN` when called with no arguments and some of the second type will try to parse `--help` as whatever format of input it should be getting, which can lead to errors.  I put together a hacky script to address this, but it's probably not the best way.

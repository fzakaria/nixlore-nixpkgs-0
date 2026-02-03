From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: move top level override into package.nix
Date: Tue, 03 Feb 2026 01:57:23 +0000
Message-ID: <485704.rc2756793428@nixpkgs.nixlore.dev>
In-Reply-To: <485704.patch.94875861d0b2@nixpkgs.nixlore.dev>
References: <485704@nixpkgs.nixlore.dev> <485704.patch.94875861d0b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485704#discussion_r2756793428
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
> @@ -8,6 +8,8 @@
>    makeBinaryWrapper,
>    ninja,
>    stdenv,
> +  # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv
> +  stdenv' ? if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv,

`stdenv'` seems a bit riskier than other `'`-suffix params, but being able to override _is_ still valuable.

I _could_ envision someone deciding they want to add a `pkgs.stdenv'` at some point. Although I hope it is as unlikely as I think it is 😁

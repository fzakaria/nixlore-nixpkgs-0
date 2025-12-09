From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Tue, 09 Dec 2025 11:45:16 +0000
Message-ID: <468273.rc2602297847@nixpkgs.nixlore.dev>
In-Reply-To: <468273.rc2595652627@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev> <468273.rc2595652627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#discussion_r2602297847
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
> @@ -105,5 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
>        thoughtpolice
>        tmarkus
>      ];
> +    broken = hwloc.meta.broken;

Checking meta.broken like that also doesn't do the right thing in certain cross scenarios.  It's why we have `lib.meta.availableOn` rather than just checking `meta.available`.  I believe there hasn't been a counterpart for broken because we don't want dependencies flipping on and off at a distance when packages become fixed/broken.

Is it really broken, rather than unsupported?

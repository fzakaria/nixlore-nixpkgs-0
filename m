From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Tue, 09 Dec 2025 14:30:59 +0000
Message-ID: <468273.rc2602921653@nixpkgs.nixlore.dev>
In-Reply-To: <468273.rc2595652627@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev> <468273.rc2595652627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#discussion_r2602921653
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
> @@ -105,5 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
>        thoughtpolice
>        tmarkus
>      ];
> +    broken = hwloc.meta.broken;

> Is it really broken, rather than unsupported?

No, unsupported is probably more accurate.  So I left `hwloc` as broken, since that one is at least close to working and has some cygwin support.  For libblake3 I did `useTBB ? lib.meta.availableOn stdenv.hostPlatform onetbb`.

This seems much less hacky.

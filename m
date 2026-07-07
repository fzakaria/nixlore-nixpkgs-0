From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/image/repart: add option for passing env
Date: Tue, 07 Jul 2026 02:19:04 +0000
Message-ID: <538774.rc3533148390@nixpkgs.nixlore.dev>
In-Reply-To: <538774.rc3527406959@nixpkgs.nixlore.dev>
References: <538774@nixpkgs.nixlore.dev> <538774.rc3527406959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538774#discussion_r3533148390
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -390,6 +397,7 @@ in
>                  imageSize
>                  sectorSize
>                  finalPartitions
> +                env
>                  ;
>                inherit fileSystems definitionsDirectory mkfsEnv;

What I meant was that when you call `pkgs.callPackage ./repart-image.nix` you can pass `env = lib.recursiveUpdate env mkfsEnv;` directly to its inputs, and drop `mkfsEnv` from `repart-image.nix`.

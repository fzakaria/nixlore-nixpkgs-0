From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: Make `base.nix` and `package.nix` not know about `wineRelease`
Date: Thu, 05 Feb 2026 21:39:28 +0000
Message-ID: <487421.rc2771267673@nixpkgs.nixlore.dev>
In-Reply-To: <487421.patch.1fe346227689@nixpkgs.nixlore.dev>
References: <487421@nixpkgs.nixlore.dev> <487421.patch.1fe346227689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487421#discussion_r2771267673
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
> @@ -18,7 +18,8 @@
>    pkg-config,
>    nixosTests,
>    supportFlags,
> -  wineRelease,
> +  pnameSuffix ? "",
> +  forceGnu17 ? false,

forceGnu17 seems overly specific if we're trying to move special cases out of base.nix, would it make sense to have an `extraCFlags` argument or similar?

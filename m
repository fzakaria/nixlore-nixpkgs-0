From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libsoup_2_4: drop
Date: Mon, 08 Jun 2026 02:55:02 +0000
Message-ID: <529295.rc3370612321@nixpkgs.nixlore.dev>
In-Reply-To: <529295.rc3370602815@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev> <529295.rc3370602815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295#discussion_r3370612321
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3001,6 +3001,10 @@ with haskellLib;
>      revision = null;
>      editedCabalFile = null;
>    } (warnAfterVersion "0.3.0.0" super.botan-bindings);
> +
> +  # 2026-05-31: Require libsoup 2.4, which has been dropped from Nixpkgs.
> +  gi-soup2 = markBroken super.gi-soup2;
> +  spike = markBroken super.spike;

my understanding is that this is standard for haskell packages in nixpkgs. aiui, nixpkgs contains the entirety of hackage, even if the package does not build, and marking broken is the standard way to exempt that. there are, as far as i can tell, a huge number of haskell packages in nixpkgs that are disabled because they are broken. if i am incorrect there, please feel free to let me know (and how to otherwise remove the package from hackage-packages.nix).

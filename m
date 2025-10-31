From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix swap creation failure
Date: Fri, 31 Oct 2025 22:35:53 +0000
Message-ID: <457346.rc2482830733@nixpkgs.nixlore.dev>
In-Reply-To: <457346.patch.feee5345272b@nixpkgs.nixlore.dev>
References: <457346@nixpkgs.nixlore.dev> <457346.patch.feee5345272b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457346#discussion_r2482830733
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -292,12 +292,13 @@ in
>              ++ lib.optional sw.randomEncryption.enable pkgs.cryptsetup;
>  
>              environment.DEVICE = sw.device;
> +            enableStrictShellChecks = true;

Turns out I was wrong and we shouldn't enable this on units we ship out of the box, because it puts GHC in the default nixos build graph (shellcheck is a haskell program). So, let's be glad we used this to check what needed fixing and remove it :) Sorry!

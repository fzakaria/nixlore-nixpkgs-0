From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gns3Packages: eval and build
Date: Tue, 26 Aug 2025 18:09:57 +0000
Message-ID: <437194.rc2301750712@nixpkgs.nixlore.dev>
In-Reply-To: <437194.patch.1a0f0b6547ed@nixpkgs.nixlore.dev>
References: <437194@nixpkgs.nixlore.dev> <437194.patch.1a0f0b6547ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437194#discussion_r2301750712
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7840,7 +7840,7 @@ with pkgs;
>  
>    #GMP ex-satellite, so better keep it near gmp
>    # A GMP fork
> -  gns3Packages = dontRecurseIntoAttrs (callPackage ../applications/networking/gns3 { });
> +  gns3Packages = recurseIntoAttrs (callPackage ../applications/networking/gns3 { });
>    gns3-gui = gns3Packages.guiStable;
>    gns3-server = gns3Packages.serverStable;

I'm unsure why these don't cause rebuilds. I would expect `gns3Packages.guiPreview` and `gns3Packages.serverPreview` to show up as such.

@anthonyroussel any idea?

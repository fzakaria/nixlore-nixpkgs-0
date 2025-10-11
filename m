From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epkowa: Allow to specify set of plugins
Date: Sat, 11 Oct 2025 17:27:24 +0000
Message-ID: <449498.rc2423059691@nixpkgs.nixlore.dev>
In-Reply-To: <449498.rc2423006599@nixpkgs.nixlore.dev>
References: <449498@nixpkgs.nixlore.dev> <449498.rc2423006599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449498#discussion_r2423059691
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14164,6 +14164,8 @@ with pkgs;
>      ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
>    };
>  
> +  epkowa-plugins = recurseIntoAttrs (callPackage ../by-name/ep/epkowa/plugins.nix { });

This line was added so that the plugins are their own top-level packages. By-name does not do this automatically for sub-package sets (and it is allowed to add those even for stuff in by-name). However this only matters so that hydra can build the packages.

Given that the license is unfree this does not matter. So I changed it now to sit on the epkowa package itself.

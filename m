From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epkowa: Allow to specify set of plugins
Date: Sat, 11 Oct 2025 16:13:05 +0000
Message-ID: <449498.rc2423006599@nixpkgs.nixlore.dev>
In-Reply-To: <449498@nixpkgs.nixlore.dev>
References: <449498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449498#discussion_r2423006599
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14164,6 +14164,8 @@ with pkgs;
>      ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
>    };
>  
> +  epkowa-plugins = recurseIntoAttrs (callPackage ../by-name/ep/epkowa/plugins.nix { });

this should be callPackages (plural). also if it's in by-name you should not need to add this line, and if you need to add this line then it should not be in by-name, unless I misunderstood by-name.

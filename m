From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Thu, 16 Oct 2025 03:28:15 +0000
Message-ID: <448889.rc2434457719@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2434457719
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,446 @@
> [...]
> +            lib.concatLines
> +          ]}
> +          }
> +        '';
> +        passAsFile = [ "serversList" ];
> +      }
> +      ''
> +        cp -r ${pkgs.librespeed-rust}/assets $out

Should this (and the one a few lines down) maybe be `${cfg.package}` instead of fixing the package reference? I don't know if this needs to be the rust package when using the go implementation or something, but I would assume it's better to always get the assets from whatever package is being used.

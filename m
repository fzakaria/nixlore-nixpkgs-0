From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Thu, 16 Oct 2025 22:30:48 +0000
Message-ID: <448889.rc2437611605@nixpkgs.nixlore.dev>
In-Reply-To: <448889.rc2434457719@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.rc2434457719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2437611605
X-GitHub-Login: SuperSandro2000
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

Yeah, we should always use cfg.package regardless. I did not test anything with the go package and I don't think we really need to support it.

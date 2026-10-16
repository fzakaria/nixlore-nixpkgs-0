From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add tmpFs option
Date: Fri, 16 Oct 2026 20:39:19 +0000
Message-ID: <572731.rc4299111753@nixpkgs.nixlore.dev>
In-Reply-To: <572731.rc4240769637@nixpkgs.nixlore.dev>
References: <572731@nixpkgs.nixlore.dev> <572731.rc4240769637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572731#discussion_r4299111753
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -459,47 +479,52 @@ let
> [...]
> -        ++ [ "--pull ${escapeShellArg container.pull}" ]
> -        ++ map escapeShellArg container.extraOptions
> -        ++ [ container.image ]
> -        ++ map escapeShellArg container.cmd
> -      );
> +      script =
> +        let
> +          concatOptions = O: if O == [ ] then "" else ":" + (concatStringsSep "," O);

tested on a local nixosconfiguration

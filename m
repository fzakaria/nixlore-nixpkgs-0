From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add tmpFs option
Date: Sun, 11 Oct 2026 07:52:31 +0000
Message-ID: <572731.rc4240769637@nixpkgs.nixlore.dev>
In-Reply-To: <572731.patch.6505abb2249d@nixpkgs.nixlore.dev>
References: <572731@nixpkgs.nixlore.dev> <572731.patch.6505abb2249d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572731#discussion_r4240769637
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

if you escape the mount options then it will string wrap `size=xm` which gets a bit wonky when docker/podman tries to parse it

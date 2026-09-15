From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voxtype: add HIP variant
Date: Tue, 15 Sep 2026 09:10:46 +0000
Message-ID: <557139.rc4013942341@nixpkgs.nixlore.dev>
In-Reply-To: <557139.patch.3bf333d7d465@nixpkgs.nixlore.dev>
References: <557139@nixpkgs.nixlore.dev> <557139.patch.3bf333d7d465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557139#discussion_r4013942341
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype-hip/package.nix b/pkgs/by-name/vo/voxtype-hip/package.nix
> @@ -1,6 +1,7 @@
>  {
>    voxtype,
> -  ...
>  }@args:
>  
> -voxtype.override ({ hipSupport = true; } // removeAttrs args [ "voxtype" ])
> +(voxtype.override ({ hipSupport = true; } // removeAttrs args [ "voxtype" ])).overrideAttrs (prev: {
> +  passthru = removeAttrs prev.passthru [ "update-script" ];

So @SuperSandro that is the way to deal with https://github.com/nix-community/nixpkgs-update/issues/437 ? I think this should be solved under `nixpkgs-update`.

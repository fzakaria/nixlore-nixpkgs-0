From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20251110.0 -> 20260406.0
Date: Wed, 08 Apr 2026 23:09:16 +0000
Message-ID: <503624.rc3054643881@nixpkgs.nixlore.dev>
In-Reply-To: <503624.patch.194ff685cd1d@nixpkgs.nixlore.dev>
References: <503624@nixpkgs.nixlore.dev> <503624.patch.194ff685cd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503624#discussion_r3054643881
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -60,6 +60,10 @@ buildGoModule {
>      mv $out/bin/shim $out/bin/containerd-shim-runsc-v1
>    '';
>  
> +  patches = [ ./fix-go-mod-tidy.diff ];
> +
> +  goSum = ./go.sum;

One question, do we have to provide the go.sum file? Seems to build fine without it, and there's no other use of goSum treewide.

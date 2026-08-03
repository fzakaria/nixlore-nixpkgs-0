From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] networkmanager: 1.56.0 -> 1.58.0
Date: Mon, 03 Aug 2026 00:17:04 +0000
Message-ID: <548280.rc3700686744@nixpkgs.nixlore.dev>
In-Reply-To: <548280.rc3697076955@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev> <548280.rc3697076955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280#discussion_r3700686744
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
> @@ -79,60 +96,63 @@ stdenv.mkDerivation (finalAttrs: {
>      "doc"
>    ];
>  
> +  # TODO: only disable for clang used for bpf builds
> +  # this breaks clang target bpf, which does not support -fzero-call-used-regs=used-gpr
> +  hardeningDisable = [ "zerocallusedregs" ];

fwiw systemd does the same since #328648.

I looked into this and all I could come up with are hacks and hacks.

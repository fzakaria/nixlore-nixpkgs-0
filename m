From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayvr: 26.7.1 -> 26.8.0, fix xwayland-satellite executable path, fix uidev
Date: Mon, 10 Aug 2026 07:13:42 +0000
Message-ID: <550990.rc3747357933@nixpkgs.nixlore.dev>
In-Reply-To: <550990.rc3747101745@nixpkgs.nixlore.dev>
References: <550990@nixpkgs.nixlore.dev> <550990.rc3747101745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550990#discussion_r3747357933
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -77,6 +89,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ]
>    ++ lib.optionals withOpenVR [ "openvr" ];
>  
> +  postFixup = ''

hmm, why is that? Reading the standard environment documentation, it says the install phase is just responsible for moving stuff about, the fixup phase is where post-processing is done to fix the output files, strip debug information, etc.

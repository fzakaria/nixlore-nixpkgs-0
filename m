From: "olillin" <olillin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-posh: 29.37.0 -> 30.4.0
Date: Fri, 31 Jul 2026 20:08:17 +0000
Message-ID: <547845.rc3693084560@nixpkgs.nixlore.dev>
In-Reply-To: <547845.patch.831e82d3ce48@nixpkgs.nixlore.dev>
References: <547845@nixpkgs.nixlore.dev> <547845.patch.831e82d3ce48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547845#discussion_r3693084560
X-GitHub-Login: olillin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
> @@ -31,11 +31,6 @@ buildGoModule (finalAttrs: {
>      "static_build"
>    ];
>  
> -  postPatch = ''
> -    # these tests requires internet access
> -    rm cli/image/image_test.go config/migrate_glyphs_test.go cli/upgrade/notice_test.go segments/upgrade_test.go
> -  '';
> -

The `postPatch` statement also disables other tests than `cli/image/image_test.go`. These are still present in upstream so should not be removed

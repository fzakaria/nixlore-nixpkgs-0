From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: fix buffer overflow crash
Date: Fri, 19 Jun 2026 16:30:31 +0000
Message-ID: <533325.rc3443641287@nixpkgs.nixlore.dev>
In-Reply-To: <533325.patch.9e50ad3651f7@nixpkgs.nixlore.dev>
References: <533325@nixpkgs.nixlore.dev> <533325.patch.9e50ad3651f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533325#discussion_r3443641287
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfsdump/package.nix b/pkgs/by-name/xf/xfsdump/package.nix
> @@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
>      libxfs
>      ncurses
>    ];
> +  # xfsdump doesn't use flexible array. The old dh_name[6] causes buffer
> +  # overflow crash while strcpy() in various places.
> +  hardeningDisable = [ "fortify" ];

Does  `hardeningDisable = [ "fortify3" ];` work?

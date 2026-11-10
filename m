From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: Fix build
Date: Tue, 10 Nov 2026 20:44:17 +0000
Message-ID: <585679.rc4530298678@nixpkgs.nixlore.dev>
In-Reply-To: <585679.patch.9bfbda42756a@nixpkgs.nixlore.dev>
References: <585679@nixpkgs.nixlore.dev> <585679.patch.9bfbda42756a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585679#discussion_r4530298678
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
> @@ -38,8 +39,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      libglvnd
>      libxkbcommon
>      openssl
> +    zstd
>    ];
>  
> +  # zarchive's zstd-sys dependency links against libzstd statically, but

Can we make it link to the dynamic version instead? Like are there environment variable that can do this?

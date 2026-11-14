From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: Fix build
Date: Sat, 14 Nov 2026 05:01:57 +0000
Message-ID: <585679.rc4571587942@nixpkgs.nixlore.dev>
In-Reply-To: <585679.rc4530298678@nixpkgs.nixlore.dev>
References: <585679@nixpkgs.nixlore.dev> <585679.rc4530298678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585679#discussion_r4571587942
X-GitHub-Login: RossSmyth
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

This is emitted here: https://github.com/NiceneNerd/zarchive-rs/blob/21d7eee126c7c3c2e6dac7efe5e8512b5d297493/build.rs#L8

It's not reasonably possible to override.

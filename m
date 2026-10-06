From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: fix tests on musl
Date: Tue, 06 Oct 2026 16:16:17 +0000
Message-ID: <570907.rc4197756775@nixpkgs.nixlore.dev>
In-Reply-To: <570907.patch.a66e91bfe80c@nixpkgs.nixlore.dev>
References: <570907@nixpkgs.nixlore.dev> <570907.patch.a66e91bfe80c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570907#discussion_r4197756775
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -105,6 +105,16 @@ stdenv.mkDerivation (finalAttrs: {
>      ./separate-build-and-host-tcl.patch
>    ];
>  
> +  # capi3c.test is a copy of capi3.test, but upstream only disabled the
> +  # intentional use-after-free cases in the original. They segfault with
> +  # allocators that return freed memory to the OS eagerly, such as musl's.
> +  postPatch = ''

Should we gate this one behind `isMusl` as well?

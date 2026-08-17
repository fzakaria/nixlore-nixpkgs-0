From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openvino: add npu support
Date: Mon, 17 Aug 2026 01:44:56 +0000
Message-ID: <553041.rc3793370586@nixpkgs.nixlore.dev>
In-Reply-To: <553041.rc3793279813@nixpkgs.nixlore.dev>
References: <553041@nixpkgs.nixlore.dev> <553041.rc3793279813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553041#discussion_r3793370586
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -51,11 +54,30 @@ let
>      ]
>    );
>  
> -in
> +  npuCompiler = lib.optionalAttrs npuSupport (stdenv.mkDerivation {

Also, no need for `optionalAttrs` here -- nix is lazy so `npuCompiler` is only fetched if forced, which is guarded benhind `npuSupport` further down in the file.

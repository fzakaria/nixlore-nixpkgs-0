From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxr-loader: enable darwin build
Date: Thu, 29 Jan 2026 14:11:34 +0000
Message-ID: <484459.rc2741855493@nixpkgs.nixlore.dev>
In-Reply-To: <484459.rc2734795213@nixpkgs.nixlore.dev>
References: <484459@nixpkgs.nixlore.dev> <484459.rc2734795213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484459#discussion_r2741855493
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openxr-loader/package.nix b/pkgs/by-name/op/openxr-loader/package.nix
> @@ -45,16 +47,16 @@ stdenv.mkDerivation rec {
>    outputs = [
>      "out"
>      "dev"
> -    "layers"
> -  ];
> +  ]
> +  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "layers";

I created https://github.com/KhronosGroup/OpenXR-SDK-Source/issues/582 and referenced it in a comment

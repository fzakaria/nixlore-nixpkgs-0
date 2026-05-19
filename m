From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.194 -> 0.195
Date: Tue, 19 May 2026 19:40:03 +0000
Message-ID: <511320.rc3269117501@nixpkgs.nixlore.dev>
In-Reply-To: <511320.rc3262998547@nixpkgs.nixlore.dev>
References: <511320@nixpkgs.nixlore.dev> <511320.rc3262998547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511320#discussion_r3269117501
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
> @@ -57,13 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      name = "fix-aarch64_attributes.patch";
> -      url = "https://sourceware.org/git/?p=elfutils.git;a=patch;h=b27adc5262e807f341ca0a4910ce04294144f79a";
> -      hash = "sha256-hksO5HXL9Jv5E4o2rI4NAgQp+4z+Lg7Wn/AdW7fpr0c=";
> -    })
> -    # https://patchwork.sourceware.org/project/elfutils/patch/20251205145241.1165646-1-arnout@bzzt.net/
> -    ./test-run-sysroot-reliability.patch
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isMusl [ ./musl-error_h.patch ];

`$ nix build --no-link github:NixOS/nixpkgs/pull/511320/head#pkgsMusl.elfutils -j1` builds fine here

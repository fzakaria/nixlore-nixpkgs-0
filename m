From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smeagol: de-vendor libgit2, libz, zstd and enable __structuredAttrs
Date: Thu, 08 Oct 2026 03:04:05 +0000
Message-ID: <571265.rc4214166985@nixpkgs.nixlore.dev>
In-Reply-To: <571265.patch.07021444e890@nixpkgs.nixlore.dev>
References: <571265@nixpkgs.nixlore.dev> <571265.patch.07021444e890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571265#discussion_r4214166985
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smeagol/package.nix b/pkgs/by-name/sm/smeagol/package.nix
> @@ -19,6 +24,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    libgit2
> +    libz
> +    zstd
> +  ];
> +
> +  env = {
> +    LIBGIT2_NO_VENDOR = "1";
> +    LIBZ_SYS_STATIC = "0";

NOTE:

Smeagol still uses libz-sys 1.1.23, but this ENV works in 1.1.24 and later.
I did not notice this when I opened this PR. However, keeping this ENV causes no problems, and it will work with the next package update. So I prefer to keep it as is.

https://github.com/rust-lang/libz-sys/commit/5cccbe77b02cec69641856025a1744b1ca9558ed
https://github.com/AustinWise/smeagol/blob/0.5.1/Cargo.lock#L1163-L1165

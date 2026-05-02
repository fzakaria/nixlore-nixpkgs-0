From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasr: fix build with gcc15
Date: Sat, 02 May 2026 03:21:11 +0000
Message-ID: <511186.rc3176013497@nixpkgs.nixlore.dev>
In-Reply-To: <511186.rc3137365584@nixpkgs.nixlore.dev>
References: <511186@nixpkgs.nixlore.dev> <511186.rc3137365584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511186#discussion_r3176013497
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yasr/package.nix b/pkgs/by-name/ya/yasr/package.nix
> @@ -19,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (fetchDebianPatch {
> +      pname = "yasr";
> +      version = "0.6.9";
> +      debianRevision = "12";
> +      patch = "gcc-15";
> +      hash = "sha256-KraGxm1RegJpDGQMlo7OaLFBf8l+V8VO65ftjGDOJeg=";
> +    })
>    ]; # taken from the debian yasr package

As suggested, ignore these old comments, makes more sense to move this to a nixos module so that we can have some more influence about what backends are present/used

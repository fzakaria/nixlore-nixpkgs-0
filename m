From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasr: fix build with gcc15
Date: Fri, 24 Apr 2026 23:21:35 +0000
Message-ID: <511186.rc3140753066@nixpkgs.nixlore.dev>
In-Reply-To: <511186.rc3137365584@nixpkgs.nixlore.dev>
References: <511186@nixpkgs.nixlore.dev> <511186.rc3137365584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511186#discussion_r3140753066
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

Actually, maybe `wrapProgram` would be better. Didn't realise it existed, and should be a drop in replacement, removing the need for the mv before wrapping yasr.

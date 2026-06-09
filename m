From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 09 Jun 2026 14:42:36 +0000
Message-ID: <521460.rc3381538597@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc3381477262@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc3381477262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3381538597
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    flac
> +    libxslt
> +    stdenv.cc.cc.lib
> +  ]
> +  ++ electron_42.buildInputs;
> +
> +  postPatch = ''
> +    [ ... ]

This patch is required for the builder to properly pickup the provided electron instead of trying to download it while sand-boxed. I tried to remove it to make sure It was still needed and the build does still fail without it.

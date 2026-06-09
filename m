From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Tue, 09 Jun 2026 20:48:32 +0000
Message-ID: <511134.rc3383752533@nixpkgs.nixlore.dev>
In-Reply-To: <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev> <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#discussion_r3383752533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute/package.nix b/pkgs/by-name/lu/lute/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +    ./dont-build-dependencies.patch
> +    ./rename-link-libraries.patch
> +    ./rename-crypto-symbols.patch
> +  ];
> +
> +  preConfigure = ''
> +    rm -rf lute/extern/*
> +    mv luau uSockets uWebSockets lute/extern

If we move them here anyhow, we might as we copy them from the other sources and do chmod +w, unpackPhase also does that.

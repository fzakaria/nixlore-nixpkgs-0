From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Sat, 15 Aug 2026 10:31:03 +0000
Message-ID: <511735.rc3789189347@nixpkgs.nixlore.dev>
In-Reply-To: <511735.rc3157766533@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev> <511735.rc3157766533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#discussion_r3789189347
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +    "--libc=glibc"
> +    "--os=linux"
> +  ];
> +  prePnpmInstall = ''
> +    pnpm config set fetch-retries 5
> +    pnpm config set fetch-retry-maxtimeout 120000
> +    pnpm config set fetch-retry-mintimeout 20000
> +  '';

These flags constrain pnpm optional dependencies to the desktop package’s only supported target, `x86_64-linux` with glibc.

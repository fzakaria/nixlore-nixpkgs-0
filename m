From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {hister,nixos/hister,nixosTests.hister}: init at 0.17.0
Date: Thu, 13 Aug 2026 08:36:04 +0000
Message-ID: <512162.rc3773728479@nixpkgs.nixlore.dev>
In-Reply-To: <512162.rc3773362651@nixpkgs.nixlore.dev>
References: <512162@nixpkgs.nixlore.dev> <512162.rc3773362651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512162#discussion_r3773728479
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hister/package.nix b/pkgs/by-name/hi/hister/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +  buildInputs = [ sqlite ];
> +
> +  tags = [ "libsqlite3" ];
> +
> +  preBuild = ''
> +    mkdir -p server/static/app
> +    cp -r ${finalAttrs.passthru.frontend}/* server/static/app/

I tried this, but Go's //go:embed all:app/* doesn't work with the symlinked tree. It fails with cannot embed directory app/_app: in non-directory app

The copy only exists in the temporary build directory, and the frontend store path isn't included in the runtime closure, so I left it as is

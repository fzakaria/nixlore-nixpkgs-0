From: "HLudmann" <HLudmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nirimod: init at 0-unstable-2026-07-27
Date: Fri, 01 May 2026 09:02:41 +0000
Message-ID: <511328.rc3172682502@nixpkgs.nixlore.dev>
In-Reply-To: <511328.patch.bb8ac5e7cd01@nixpkgs.nixlore.dev>
References: <511328@nixpkgs.nixlore.dev> <511328.patch.bb8ac5e7cd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511328#discussion_r3172682502
X-GitHub-Login: HLudmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nirimod/package.nix b/pkgs/by-name/ni/nirimod/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    libadwaita
> +  ];
> +
> +  dependencies = [ python3Packages.pygobject3 ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'nirimod = "nirimod.main:main"' 'nirimod = "nirimod.__main__:main"'

Hi, in case you did not know, this has been fixed last week with: https://github.com/srinivasr/nirimod/commit/3ed7f4692bf6aa371e6e99770d20b5f2650ca3ac

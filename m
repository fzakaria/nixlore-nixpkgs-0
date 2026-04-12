From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdformat: init at 0.2.0
Date: Sun, 12 Apr 2026 19:24:09 +0000
Message-ID: <509234.rc3070052746@nixpkgs.nixlore.dev>
In-Reply-To: <509234.patch.f7afb1dc30fb@nixpkgs.nixlore.dev>
References: <509234@nixpkgs.nixlore.dev> <509234.patch.f7afb1dc30fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509234#discussion_r3070052746
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "LSBLK_PATH=${lib.getExe' util-linuxMinimal "lsblk"}"
> +  ];
> +
> +  # No install target
> +  dontInstall = true;
> +
> +  postBuild = ''
> +    install -Dm755 ${finalAttrs.pname} $out/bin/${finalAttrs.pname}

Why not an installPhase (decorated with pre+post hooks)?

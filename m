From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Thu, 30 Jul 2026 17:12:18 +0000
Message-ID: <491344.rc3684767096@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3684767096
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Open-source mod manager from Nexus Mods";
> +    homepage = "https://github.com/Nexus-Mods/Vortex";
> +    changelog = "https://github.com/Nexus-Mods/Vortex/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

As-is, this redistributes 7zip with RAR support, so we are governed by https://github.com/Nexus-Mods/7z-bin/blob/025786f01319526b56400b0410af6268adc1125c/License.txt which has the same unfree implications as [`pkgs._7zz-rar`](https://search.nixos.org/packages?channel=unstable&show=_7zz-rar).

Ideally, we replace Nexus-Mods/7z-bin with JS bindings for Nixpkgs' `_7zz` and give end-users a "unfree mode" override that uses `_7zz-rar` instead (like we did in `nexusmods-app`).

But for now, we must mark this as `unfreeRedistributable`.

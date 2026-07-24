From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purefetch: init at 0.2.7
Date: Fri, 24 Jul 2026 12:38:27 +0000
Message-ID: <545037.rc3645351344@nixpkgs.nixlore.dev>
In-Reply-To: <545037.rc3641828827@nixpkgs.nixlore.dev>
References: <545037@nixpkgs.nixlore.dev> <545037.rc3641828827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545037#discussion_r3645351344
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/purefetch/package.nix b/pkgs/by-name/pu/purefetch/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    changelog = "https://github.com/ooonea/purefetch/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    mainProgram = "purefetch";
> +    maintainers = with lib.maintainers; [ ooonea ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Kept `linux ++ darwin` deliberately: the platform layer is cfg-split between a Linux backend (raw syscalls + /proc, /sys) and a Darwin one (direct libSystem FFI) — there is no BSD backend, so `platforms.unix` would advertise systems the tool cannot actually build for.

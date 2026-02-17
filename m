From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Tue, 17 Feb 2026 17:31:47 +0000
Message-ID: <491344.rc2818210091@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r2818210091
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,284 @@
> [...]
> +        comment = "Mod manager from Nexus Mods";
> +        exec = "vortex --download %u";
> +        icon = "vortex";
> +        startupWMClass = "Vortex";
> +        categories = ["Game"];
> +        mimeTypes = ["x-scheme-handler/nxm"];
> +      })
> +    ];

Generally, if upstream provides or builds a sane desktop-entry, I prefer to use that (often with some `postInstall` patches). This is fine if our desktop entry must be significantly different or upstream doesn't build one (yet).

I'm not convinced it is correct to _always_ exec with `--download`, though. Shouldn't that only be used when handling `x-scheme-handler/nxm`?

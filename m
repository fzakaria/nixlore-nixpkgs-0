From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Fri, 21 Aug 2026 17:42:10 +0000
Message-ID: <552415.rc3832403805@nixpkgs.nixlore.dev>
In-Reply-To: <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev> <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#discussion_r3832403805
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libGL
> +    libxkbcommon
> +    vulkan-loader
> +    wayland
> +  ];

These don't seem to be needed when they get loaded through `LD_LIBRARY_PATH` anyway.

```suggestion
  buildInputs = [
    libxkbcommon
    wayland
  ];
```

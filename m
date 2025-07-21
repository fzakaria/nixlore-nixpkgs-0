From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.Slint.slint: init at 1.12.1
Date: Mon, 21 Jul 2025 16:24:06 +0000
Message-ID: <427177.rc2219675102@nixpkgs.nixlore.dev>
In-Reply-To: <427177.rc2219654150@nixpkgs.nixlore.dev>
References: <427177@nixpkgs.nixlore.dev> <427177.rc2219654150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427177#discussion_r2219675102
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/slint.slint/default.nix b/pkgs/applications/editors/vscode/extensions/slint.slint/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    stdenv.cc.cc.lib
> +    libxkbcommon
> +    fontconfig
> +    freetype
> +    libinput
> +    libgbm
> +    libgcc
> +  ];

Slint extension uses a bundled LSP binary, and it's not statically linked, so it won't run without patching; I guess it's possible to symlink slint-lsp from nixpkgs instead of patching the bundled one, but it'll be slightly more complex and it may break if there's a version mismatch

https://github.com/slint-ui/slint/issues/2577

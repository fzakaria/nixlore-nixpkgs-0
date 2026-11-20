From: "bear-dev" <bear-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: 2.4.2 -> 2.5.3
Date: Fri, 20 Nov 2026 00:34:40 +0000
Message-ID: <588520.rc4637009809@nixpkgs.nixlore.dev>
In-Reply-To: <588520.rc4625851409@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev> <588520.rc4625851409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520#discussion_r4637009809
X-GitHub-Login: bear-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -49,26 +56,36 @@ let
> [...]
>      }).overrideAttrs
>        (old: {
> +        # Workaround wxWidgets #27215: reused modal dialogs stop appearing after their
> +        # first use. Reported upstream in 3.3.5, but also observed with wxWidgets 3.3.4
> +        # https://github.com/wxWidgets/wxWidgets/issues/27215
> +        patches = (old.patches or [ ]) ++ [
> +          ./patches/wxwidgets-dialog-returncode.patch
> +        ];

OrcaSlicer uses the GTK backend on Linux/NixOS, so only the GTK change is needed to fix this dialog issue - `src/gtk/dialog.cpp` file patch

From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: 2.4.2 -> 2.5.3
Date: Thu, 19 Nov 2026 07:59:32 +0000
Message-ID: <588520.rc4625851409@nixpkgs.nixlore.dev>
In-Reply-To: <588520.patch.a7f43f4eae58@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev> <588520.patch.a7f43f4eae58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520#discussion_r4625851409
X-GitHub-Login: FirelightFlagboy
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

**polish:** Maybe we should consider applying the full patch to wxWidgets to `wx/wxwidgets_3_3/package.nix` 🤔

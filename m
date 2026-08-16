From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 05:14:09 +0000
Message-ID: <552866.rc3791001334@nixpkgs.nixlore.dev>
In-Reply-To: <552866.rc3790957442@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.rc3790957442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3791001334
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -489,6 +489,49 @@ let
> [...]
> +            propagatedUserEnvPkgs = (old.propagatedUserEnvPkgs or [ ]) ++ [ pkgs.qrencode ];
> +
> +            preBuild =
> +              (old.preBuild or "")
> +              + "\n"
> +              + ''
> +                tdlibVersion="$(pkg-config --modversion tdjson)"
> +                TELEGA_TDLIB_VERSION="$tdlibVersion" emacs --batch -Q --eval '

[telega has version check internally at runtime instead of build time](https://github.com/zevlg/telega.el/blob/693712fb0c20ffe3f74edcd6b37f091d5a112279/telega.el#L14). I suggest to add tdlib version check in the telega sever build at upstream instead here, which is more compatible and robust. However, it may be hard because telega doesn't use autotools/cmake/others as build system.

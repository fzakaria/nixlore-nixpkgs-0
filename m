From: "DzmingLi" <DzmingLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 06:41:09 +0000
Message-ID: <552866.rc3791152161@nixpkgs.nixlore.dev>
In-Reply-To: <552866.rc3790957442@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.rc3790957442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3791152161
X-GitHub-Login: DzmingLi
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

I agree, the server build is the right place for a verison check, so I'll drop the nixpkgs-side check

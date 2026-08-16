From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 04:43:06 +0000
Message-ID: <552866.rc3790957442@nixpkgs.nixlore.dev>
In-Reply-To: <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3790957442
X-GitHub-Login: jian-lin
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

> Add a mandatory build-time check that reads telega's declared TDLib bounds

Shouldn't this check be done by upstream telega.el?  If not, compared to manually parse elisp file to find those two versions, I think it is better to create an upstream PR to move definition of those versions to a separate file which can be directly `load`ed.

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 04:05:34 +0000
Message-ID: <552866.rc3790907091@nixpkgs.nixlore.dev>
In-Reply-To: <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3790907091
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -489,6 +489,49 @@ let
> [...]
> +              + "\n"
> +              + ''
> +                tdlibVersion="$(pkg-config --modversion tdjson)"
> +                TELEGA_TDLIB_VERSION="$tdlibVersion" emacs --batch -Q --eval '
> +                  (let ((tdlib-version (getenv "TELEGA_TDLIB_VERSION"))
> +                        min-version max-version min-found max-found)
> +                    (unless (and tdlib-version (not (string= tdlib-version "")))
> +                      (error "pkg-config returned an empty TDLib version"))

It is better to give different error for `TELEGA_TDLIB_VERSION` not defined and `TELEGA_TDLIB_VERSION` being an empty string.

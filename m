From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 04:46:14 +0000
Message-ID: <552866.rc3790961841@nixpkgs.nixlore.dev>
In-Reply-To: <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3790961841
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -489,6 +489,49 @@ let
>                pkgs.zlib
>              ];
>              nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.pkg-config ];
> +            propagatedUserEnvPkgs = (old.propagatedUserEnvPkgs or [ ]) ++ [ pkgs.qrencode ];

There are issues with `propagatedUserEnvPkgs`.  I suggest [patching qrencode][1].  See one example using `substituteInPlace` in the `postPatch` of `telega` below.

[1]: https://github.com/zevlg/telega.el/blob/c7273cce799d60b6c8bb470cfa26ed267324ff02/telega-tdlib-events.el#L1357

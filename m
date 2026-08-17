From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Mon, 17 Aug 2026 17:39:15 +0000
Message-ID: <552866.rc3797593316@nixpkgs.nixlore.dev>
In-Reply-To: <552866.rc3792200741@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.rc3792200741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3797593316
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -499,6 +499,8 @@ let
>                substituteInPlace telega-sticker.el --replace '"ffmpeg' '"${pkgs.ffmpeg}/bin/ffmpeg'
>  
>                substituteInPlace telega-vvnote.el --replace '"ffmpeg' '"${pkgs.ffmpeg}/bin/ffmpeg'
> +
> +              substituteInPlace telega-tdlib-events.el --replace-fail '(executable-find "qrencode")' '"${lib.getExe pkgs.qrencode}"'

This is the last blocking change.  When fixed (either switching back to `propagatedUserEnvPkgs` or dropping it), this PR is good to go, I think.

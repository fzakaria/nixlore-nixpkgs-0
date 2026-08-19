From: "DzmingLi" <DzmingLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Wed, 19 Aug 2026 03:13:46 +0000
Message-ID: <552866.rc3809771018@nixpkgs.nixlore.dev>
In-Reply-To: <552866.rc3792200741@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.rc3792200741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3809771018
X-GitHub-Login: DzmingLi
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

Switched back to `propagatedUserEnvPkgs` for `qrencode` — the `substituteInPlace` patch and the now-inconsistent commit message have been reverted/reworded accordingly. This should resolve the QR-code `executable-find` issue while keeping the login flow working out of the box.

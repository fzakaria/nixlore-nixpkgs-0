From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 16:17:29 +0000
Message-ID: <552866.rc3792200741@nixpkgs.nixlore.dev>
In-Reply-To: <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3792200741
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

Sorry, after taking a closer look at telaga, I find that this patch via `substituteInPlace` is not enough because telaga calls `executable-find` *again* to find `qrencode` in `telega-docker-host-cmd-find`.

Now Vonfry's [comment][1] makes better sense to me.  Alternatively, we can switch back to your initial `propagatedUserEnvPkgs`.

Sorry for my previous wrong [suggestion][2].

[1]: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3791008718
[2]: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3790961841

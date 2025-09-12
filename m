From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.pdf-meta-edit: replace pdftk program
Date: Fri, 12 Sep 2025 08:36:39 +0000
Message-ID: <442282.rc2343452319@nixpkgs.nixlore.dev>
In-Reply-To: <442282.r3215421257@nixpkgs.nixlore.dev>
References: <442282@nixpkgs.nixlore.dev> <442282.r3215421257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442282#discussion_r2343452319
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/pdf-meta-edit-use-command.diff b/pkgs/applications/editors/emacs/elisp-packages/pdf-meta-edit-use-command.diff
> @@ -0,0 +1,13 @@
> [...]
> +--- a/pdf-meta-edit.el
> ++++ b/pdf-meta-edit.el
> +@@ -132,7 +132,7 @@ metadata of PDF-FILE."
> +   (unless pdf-meta-edit-command
> +     (error "Please ensure the system executable `pdftk' is installed and specified by the `pdf-meta-edit-command' option"))
> +   (let* ((metadata-buf-name (pdf-meta-edit--buffer-name pdf-file))
> +-         (metadata-dump-command (format "pdftk \"%s\" dump_data" pdf-file))
> ++         (metadata-dump-command (concat pdf-meta-edit-command " \"" pdf-file "\" dump_data"))

I see your upstream [PR].  Nice!

If your upstream [PR] is merged **soon** (say, in a few days), it will be automatically included after the next bump of all elisp packages.  If we vendor your upstream [PR] now, we have to remove it after that bump or `pdf-meta-edit` will fail to build.  So I think it is better to not vendor it to save us some extra work at the price of a longer window that `pdf-meta-edit` is broken.

[PR]: https://github.com/krisbalintona/pdf-meta-edit/pull/2

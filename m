From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 16:16:40 +0000
Message-ID: <563175.rc4303424469@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303424469
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -42,191 +43,241 @@ let
> [...]
> +              (was-set (getenv "emacsWithPackages_xdgDataDirsWasSet"))
> +              (xdg-data-dirs (getenv "XDG_DATA_DIRS")))
> +          (when wrapper-site-data
> +            (let ((prefix (concat wrapper-site-data path-separator)))
> +              (cond
> +              ;; The wrapper directory is the entire value: originally unset
> +              ;; or empty.
> +              ((equal xdg-data-dirs wrapper-site-data)

```suggestion
               ;; The wrapper directory is the entire value: originally unset
               ;; or empty.
               ((equal xdg-data-dirs wrapper-site-data)
```

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Fri, 10 Oct 2025 06:36:53 +0000
Message-ID: <450065.rc2418649091@nixpkgs.nixlore.dev>
In-Reply-To: <450065.patch.87f93d54c572@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev> <450065.patch.87f93d54c572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#discussion_r2418649091
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -60,7 +60,7 @@
>    systemdLibs,
>    tree-sitter,
>    texinfo,
> -  webkitgtk_4_0,
> +  # webkitgtk_4_0,

```
> checking for webkit2gtk-4.1 >= 2.12 webkit2gtk-4.1 < 2.41.92... no
> checking for webkit2gtk-4.0 >= 2.12 webkit2gtk-4.0 < 2.41.92... no
> configure: error: xwidgets requested but WebKitGTK+ or WebKit framework not found.
```
From the build log, `webkitgtk_4_1` probably is also fine.  However, currently, we can not test if `webkitgtk_4_1` works for Emacs because our webkitgtk is too new.

Maybe it is better to bump to `webkitgtk_4_1` directly?

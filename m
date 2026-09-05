From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs31-macport: init
Date: Sat, 05 Sep 2026 12:55:37 +0000
Message-ID: <560007.rc3940687734@nixpkgs.nixlore.dev>
In-Reply-To: <560007.patch.736aa1aa217b@nixpkgs.nixlore.dev>
References: <560007@nixpkgs.nixlore.dev> <560007.patch.736aa1aa217b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560007#discussion_r3940687734
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -130,16 +139,39 @@ in
> [...]
>      ];
>    });
> +
> +  emacs31-macport = import ./make-emacs.nix (mkArgs {
> +    pname = "emacs-mac";
> +    version = "31.1.50";
> +    variant = "macport";
> +    rev = "617ada906640ac5694cbec9f5fccf2246b17e21d"; # Tip of emacs-mac-31 as of 2026-09-02

We only package tagged Emacs commits in Nixpkgs:

- either pretests `XX.0.9X` (such as 31.0.91) and release candidates (such as 31.1-rc1) which are intended to be tested by users
- or normal releases (such as 31.1).

A random commit of Emacs should be packaged in emacs-overlay, not Nixpkgs.

If `emacs-macport` does not tag pretests or release candidates, should we ask them for one?  WDYT @kfiz?

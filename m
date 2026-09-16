From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs31-macport: init
Date: Wed, 16 Sep 2026 04:19:39 +0000
Message-ID: <560007.rc4022454639@nixpkgs.nixlore.dev>
In-Reply-To: <560007.patch.736aa1aa217b@nixpkgs.nixlore.dev>
References: <560007@nixpkgs.nixlore.dev> <560007.patch.736aa1aa217b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560007#discussion_r4022454639
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -130,16 +139,39 @@ in
> [...]
> +        # tree-sitter 0.26 compatibility fix, see https://bugs.gentoo.org/971731
> +        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/30.2/02_all_ts-query-pred.patch?id=86190bf195b3e17108372d8ad89eb57037180dd2";
> +        hash = "sha256-0GPyfKLSaB09a8hamrSf6lx4Qk8Big4AKMOivkN1wEM=";
>        })
>      ];
>    });
> +
> +  emacs31-macport = import ./make-emacs.nix (mkArgs {

Do not forget to patch [CVE-2024-53920][1] in case `emacs31-macport` does not base on Emacs 31.2.  Here is how we patch it for `emacs30-macport`: https://github.com/NixOS/nixpkgs/pull/563602

[1]: https://www.openwall.com/lists/oss-security/2026/09/14/1

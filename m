From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: update patches for tree-sitter 0.26 compatibility
Date: Sat, 25 Apr 2026 14:04:44 +0000
Message-ID: <513084.rc3142039453@nixpkgs.nixlore.dev>
In-Reply-To: <513084.rc3139013288@nixpkgs.nixlore.dev>
References: <513084@nixpkgs.nixlore.dev> <513084.rc3139013288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513084#discussion_r3142039453
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -252,13 +252,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      pkg-config
> -  ]
> -  ++ lib.optionals (variant == "macport") [
>      texinfo
>    ]
>    ++ lib.optionals srcRepo [
>      autoreconfHook
> -    texinfo

`texinfo` is needed here because one patch changes `.texi` so we need `texinfo` to build new info manual.

---

RE closure: 

In principle, `emacs` closure only contains runtime dependencies such as `buildInputs`.  `texinfo`, as one of `nativeBuildInputs`, is not included in the closure.

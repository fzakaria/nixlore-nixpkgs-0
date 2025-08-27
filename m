From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: replace fetchFromSavannah with mirror
Date: Wed, 27 Aug 2025 21:15:55 +0000
Message-ID: <437637.rc2305313165@nixpkgs.nixlore.dev>
In-Reply-To: <437637.rc2305146417@nixpkgs.nixlore.dev>
References: <437637@nixpkgs.nixlore.dev> <437637.rc2305146417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437637#discussion_r2305313165
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -199,11 +200,14 @@ mkDerivation (finalAttrs: {
>      ];
>  
>    postPatch = lib.concatStringsSep "\n" [
> +    (lib.optionalString srcRepo ''
> +      rm -fr .git
> +    '')

Oops, I misread the diff.  I thought you mention the style of added `find ...`.

For `rm -fr .git`, it is existing code and I prefer not changing it.  You can see it more clear in https://github.com/NixOS/nixpkgs/commit/4a2ad8134b8b40f198c71f7d8d84467d250cd714.

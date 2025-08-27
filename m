From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: replace fetchFromSavannah with mirror
Date: Wed, 27 Aug 2025 21:31:22 +0000
Message-ID: <437637.rc2305339116@nixpkgs.nixlore.dev>
In-Reply-To: <437637.rc2305146417@nixpkgs.nixlore.dev>
References: <437637@nixpkgs.nixlore.dev> <437637.rc2305146417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437637#discussion_r2305339116
X-GitHub-Login: philiptaron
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

I'm absolutely fine with any correct thing. Looks good every way ❤️

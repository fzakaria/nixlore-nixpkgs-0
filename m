From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: replace fetchFromSavannah with mirror
Date: Wed, 27 Aug 2025 19:46:32 +0000
Message-ID: <437637.rc2305146417@nixpkgs.nixlore.dev>
In-Reply-To: <437637.patch.4a2ad8134b8b@nixpkgs.nixlore.dev>
References: <437637@nixpkgs.nixlore.dev> <437637.patch.4a2ad8134b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437637#discussion_r2305146417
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

Since this is all inside of `lib.concatStringsSep "\n"`, can do:

```suggestion
    (lib.optionalString srcRepo "rm -fr .git")
```

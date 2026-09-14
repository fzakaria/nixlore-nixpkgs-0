From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Mon, 14 Sep 2026 14:38:50 +0000
Message-ID: <563175.rc4006306619@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4006306619
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -157,6 +164,9 @@ runCommand (lib.appendToName "with-packages" emacs).name
>              linkEmacsPackage $pkg
>            done
>  
> +          substitute ${fontconfigFile} $out/etc/fonts/fonts.conf \

Why is it necessary to install the config file to `$out/etc/fonts/fonts.conf`?  How is it used by its consumers?  Who are those consumers?  Why is setting `FONTCONFIG_FILE` not enough?

This file can shadow the default `/run/current-system/etc/fonts/fonts.conf`.  Is that desired?

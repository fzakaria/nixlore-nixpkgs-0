From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 14:55:08 +0000
Message-ID: <528448.rc3363477354@nixpkgs.nixlore.dev>
In-Reply-To: <528448.patch.57b71d2781b2@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.patch.57b71d2781b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3363477354
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -97,7 +97,11 @@
>    withXwidgets ?
>      !noGui
>      && (withGTK3 || withPgtk || withNS || variant == "macport")
> -    && (stdenv.hostPlatform.isDarwin || lib.versions.major version != "30"),
> +    && (
> +      stdenv.hostPlatform.isDarwin
> +      || lib.versions.major version != "30" && lib.versions.major version != "31"

31 re-enables xwidgets: https://github.com/emacs-mirror/emacs/commit/4e855f90d1b1c3996b408d3f5d9e02d0ca7fd792

This diff should be removed.

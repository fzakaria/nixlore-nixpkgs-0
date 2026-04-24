From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: update pgtk assertion
Date: Fri, 24 Apr 2026 17:01:31 +0000
Message-ID: <513118.rc3139198772@nixpkgs.nixlore.dev>
In-Reply-To: <513118.patch.c2952c30064f@nixpkgs.nixlore.dev>
References: <513118@nixpkgs.nixlore.dev> <513118.patch.c2952c30064f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513118#discussion_r3139198772
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -129,7 +129,7 @@ assert withAlsaLib -> stdenv.hostPlatform.isLinux;
>  assert withGpm -> stdenv.hostPlatform.isLinux;
>  assert withImageMagick -> (withX || withNS);
>  assert withNS -> stdenv.hostPlatform.isDarwin && !(withX || variant == "macport");
> -assert withPgtk -> withGTK3 && !withX;
> +assert withPgtk -> withGTK3 && withToolkitScrollBars && !withX;

I am slightly against this change.

- These assertions are not meant to be complete, they are to prevent obvious errors.
- The benefit of adding `withToolkitScrollBars` seems too small to me.
- On the other hand, too strict assertions need maintenance, i.e., if one day `{ withToolkitScrollBars = false; withPgtk = true; }` works, we have to update assertions.  A recent example of this is `withXwidgets`, see `meta.broken` in #512124.

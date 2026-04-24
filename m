From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: update pgtk assertion
Date: Fri, 24 Apr 2026 18:56:21 +0000
Message-ID: <513118.rc3139729660@nixpkgs.nixlore.dev>
In-Reply-To: <513118.rc3139198772@nixpkgs.nixlore.dev>
References: <513118@nixpkgs.nixlore.dev> <513118.rc3139198772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513118#discussion_r3139729660
X-GitHub-Login: panchoh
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

> But if other Emacs maintainers want to merge this, I am also fine with it.

I'm convinced by your argument.

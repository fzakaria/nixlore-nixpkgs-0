From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: update pgtk assertion
Date: Fri, 24 Apr 2026 18:16:43 +0000
Message-ID: <513118.rc3139551413@nixpkgs.nixlore.dev>
In-Reply-To: <513118.rc3139198772@nixpkgs.nixlore.dev>
References: <513118@nixpkgs.nixlore.dev> <513118.rc3139198772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513118#discussion_r3139551413
X-GitHub-Login: matthiasbeyer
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

@jian-lin ack. Do you want to close this PR then? I'll notify the author of the patch.

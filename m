From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Tue, 02 Sep 2025 04:10:42 +0000
Message-ID: <434941.rc2314865045@nixpkgs.nixlore.dev>
In-Reply-To: <434941.patch.f4acd158d7d2@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev> <434941.patch.f4acd158d7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#discussion_r2314865045
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -129,7 +129,8 @@ assert withGpm -> stdenv.hostPlatform.isLinux;
>  assert withImageMagick -> (withX || withNS);
>  assert withNS -> stdenv.hostPlatform.isDarwin && !(withX || variant == "macport");
>  assert withPgtk -> withGTK3 && !withX;
> -assert withXwidgets -> !noGui && (withGTK3 || withPgtk);
> +assert withXwidgets -> !noGui && (withGTK3 || withPgtk || withNS || variant == "macport");

`noGui` is removed from the default value of `withXwidgets` but is kept here.  Wouldn't it be better to be consistent?  Thoughts? @AndersonTorres

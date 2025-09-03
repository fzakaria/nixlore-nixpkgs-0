From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Wed, 03 Sep 2025 02:30:40 +0000
Message-ID: <434941.rc2317603689@nixpkgs.nixlore.dev>
In-Reply-To: <434941.rc2314865045@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev> <434941.rc2314865045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#discussion_r2317603689
X-GitHub-Login: AndersonTorres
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

I did not pay too much attention because it touches the Darwin ecosystem.

Indeed, I see no reason to remove `!noGui` as done above. Per consistency we should keep it in both.

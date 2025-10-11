From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Sat, 11 Oct 2025 15:37:11 +0000
Message-ID: <450065.rc2422965657@nixpkgs.nixlore.dev>
In-Reply-To: <450065.patch.87f93d54c572@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev> <450065.patch.87f93d54c572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#discussion_r2422965657
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -504,7 +506,8 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    broken = withNativeCompilation && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
> +    broken =
> +      (withNativeCompilation && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) || withWebkitgtk;

I am not sure if we should add `withWebkitgtk` here.  When `withWebkitgtk` is true, the build **succeeds**, even though the Xwidgets functionality is not available in the build result.

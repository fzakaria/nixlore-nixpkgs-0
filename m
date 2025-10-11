From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Sat, 11 Oct 2025 16:07:34 +0000
Message-ID: <450065.rc2422989686@nixpkgs.nixlore.dev>
In-Reply-To: <450065.rc2422965657@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev> <450065.rc2422965657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#discussion_r2422989686
X-GitHub-Login: jtojnar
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

`withWebkitgtk` is only true if we force enable `withXwidgets` on Linux, and then the build will fail because too new webkitgtk version.

`withXwidgets` is disabled by default since a755ead8efa1716cf72cdbe552835270281d65a6 precisely because of that.

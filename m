From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Fri, 10 Oct 2025 06:38:20 +0000
Message-ID: <450065.rc2418653357@nixpkgs.nixlore.dev>
In-Reply-To: <450065.patch.87f93d54c572@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev> <450065.patch.87f93d54c572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#discussion_r2418653357
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -504,7 +504,10 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    broken = withNativeCompilation && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
> +    broken =
> +      (withNativeCompilation && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform))
> +      # webkitgtk_4_0 was removed
> +      || withXwidgets;

```suggestion
      || withXwidgets && stdenv.hostPlatform.isLinux;
```

On darwin, `withXwidgets` does not need `webkitgtk_4_*`.

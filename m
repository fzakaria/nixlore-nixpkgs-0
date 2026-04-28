From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Tue, 28 Apr 2026 12:27:33 +0000
Message-ID: <512390.rc3154083316@nixpkgs.nixlore.dev>
In-Reply-To: <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3154083316
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  files = ''
> +    (:defaults "etc")
> +  '';
> +
> +  postInstall = ''
> +    output=$(echo $out/share/emacs/site-lisp/elpa/ghostel-*)
> +    install ${module}/lib/libghostel-module${libExt} $output/ghostel-module${libExt}
> +  '';

(I promise this is my last comment 😅)

This way, the dynamic module is available when Emacs does native compilation.  This is generally desirable and some packages do need their dynamic modules during native compilation.  For this specific package, if it starts to need the dynamic module in the future, we do not need to update this nix expression. 

```suggestion
  files = ''
    (:defaults "etc" "ghostel-module${libExt}")
  '';

  preBuild = ''
    install ${module}/lib/libghostel-module${libExt} ghostel-module${libExt}
  '';
```

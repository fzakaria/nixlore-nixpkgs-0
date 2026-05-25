From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: set optimize build flags
Date: Mon, 25 May 2026 17:10:05 +0000
Message-ID: <519062.rc3299267743@nixpkgs.nixlore.dev>
In-Reply-To: <519062.rc3295972713@nixpkgs.nixlore.dev>
References: <519062@nixpkgs.nixlore.dev> <519062.rc3295972713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519062#discussion_r3299267743
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -35,6 +35,17 @@ let
> [...]
>  
> +    dontSetZigDefaultFlags = true;
> +
> +    zigCheckFlags = [
> +      "-Dcpu=baseline"
> +    ];
> +
> +    zigBuildFlags = finalAttrs.zigCheckFlags ++ [

Again, no strong opinion here.

---

You can share things "**locally**" using a `let`-binding and its friends.

`finalAttrs` will also share the **user-overridden** `zigCheckFlags`.

So the question is: Are there `zigCheckFlags` that cannot be passed to `zigBuildFlags`?  Are users likely to add those "bad" flags to `zigCheckFlags`?

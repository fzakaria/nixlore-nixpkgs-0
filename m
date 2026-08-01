From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.ghostel: further ease overrideAttrs of local bumps
Date: Sat, 01 Aug 2026 08:38:52 +0000
Message-ID: <547999.rc3695244420@nixpkgs.nixlore.dev>
In-Reply-To: <547999.patch.6bc461fa522f@nixpkgs.nixlore.dev>
References: <547999@nixpkgs.nixlore.dev> <547999.patch.6bc461fa522f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547999#discussion_r3695244420
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -68,7 +70,8 @@ melpaBuild (finalAttrs: {
>    };
>  
>    # this can be put into mkModule, but we put it here to ease user overrideAttrs
> -  zigDeps = zig.fetchDeps {
> +  inherit zig;

I guess it's better to move `zig = zig_0_16` from `let` to here

```suggestion
  zig = zig_0_16;
```

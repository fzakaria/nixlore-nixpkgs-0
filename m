From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Sat, 18 Jul 2026 22:23:36 +0000
Message-ID: <543347.rc3609304613@nixpkgs.nixlore.dev>
In-Reply-To: <543347.patch.9dca5046aada@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.patch.9dca5046aada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3609304613
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  vimUtils,
> +  b4,
> +}:
> +vimUtils.buildVimPlugin {
> +  pname = "b4-review-vim";
> +  inherit (b4) version;
> +
> +  src = "${b4.src-misc}/misc/vim";

This should probably use `sourceRoot`, but I am not sure if there is any difference

```suggestion
  src = b4.src-misc;
  sourceRoot = "source/misc/vim";
```

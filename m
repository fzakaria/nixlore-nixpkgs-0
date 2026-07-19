From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Sun, 19 Jul 2026 08:37:54 +0000
Message-ID: <543347.rc3610208116@nixpkgs.nixlore.dev>
In-Reply-To: <543347.rc3609304613@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.rc3609304613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3610208116
X-GitHub-Login: jian-lin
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

One advantage of setting `sourceRoot` is that you can build `src` directly:

not set `sourceRoot`

```console
nix-repl> :b emacs.pkgs.b4-review-mode.src
error: expression does not evaluate to a derivation, so I can't build it
```

set `sourceRoot`:

```console
nix-repl> :b emacs.pkgs.b4-review-mode.src

This derivation produced the following outputs:
  out -> /nix/store/9mfq9870wcqvkqn48qlmb4jd012j0ghk-b4-0.15.2.tar.gz
```

---

Note that @PerchunPak's suggestion should be improved, see

https://github.com/NixOS/nixpkgs/blob/6a9414ea8f269b4dc7be8d9d7800ea7f8065934f/nixos/doc/manual/release-notes/rl-2311.section.md?plain=1#L878-L882

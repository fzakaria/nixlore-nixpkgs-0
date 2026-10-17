From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cosh:_0.4.0_=E2=86=92_0.4.1;_vimPlugins.cosh:_i?= =?utf-8?q?nit_at_0.4.1?=
Date: Sat, 17 Oct 2026 00:22:22 +0000
Message-ID: <574272.rc4300462700@nixpkgs.nixlore.dev>
In-Reply-To: <574272.patch.d1e146797612@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev> <574272.patch.d1e146797612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272#discussion_r4300462700
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +        writeTextDir "ftdetect/cosh.vim" /* vim */ ''
> +          if get(g:, 'cosh_detect_ch', 1)
> +            au BufNewFile,BufRead *.ch set filetype=cosh
> +          endif
> +        ''
> +      )
> +      ++ [ "${cosh.src}/vim" ];
> +  };

suggestion (non-blocking): with `symlinkJoin`, the plugin output is two symlinks. `syntax/cosh.vim` points into the full cosh source and `ftdetect/cosh.vim` into a separate derivation, so the plugin keeps the whole 1.1 MiB source tree in its closure for one 10 KiB file. Could we use the subdirectory as `src`, like `hurl` and `taskwarrior3` do, and install the ftdetect file in `preInstall`?

```suggestion
  src = "${cosh.src}/vim";
  # Upstream *only* ships syntax/cosh.vim, so providing a minimal ftdetect.
  # Chill is the default detection for *.ch which causes a conflict. If
  # installing the Vim plugin, force cosh by default. Opt out of detection
  # with `let g:cosh_detect_ch = 0` in one’s vimrc or, alternatively,
  # vimPlugins.cosh.override { ftdetect = false; } to entirely disable the
  # file.
  preInstall = lib.optionalString ftdetect ''
    install -Dm644 ${
      writeText "cosh-ftdetect.vim" /* vim */ ''
        if get(g:, 'cosh_detect_ch', 1)
          au BufNewFile,BufRead *.ch set filetype=cosh
        endif
      ''
    } ftdetect/cosh.vim
  '';
```

I built this together with the argument change above on x86_64-linux. The output has the same two files with identical contents, now as regular files, and the closure goes from 1.1 MiB to 10.5 KiB. `vimPlugins.cosh.override { ftdetect = false; }` still leaves only `syntax/cosh.vim`, Neovim still picks `filetype=cosh` for a `.ch` file (and `chill` with `g:cosh_detect_ch = 0`), and treefmt leaves the file unchanged.

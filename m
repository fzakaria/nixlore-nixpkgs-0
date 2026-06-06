From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fugit2-nvim: add gpgme as runtimeDeps
Date: Sat, 06 Jun 2026 08:14:01 +0000
Message-ID: <528513.rc3366967910@nixpkgs.nixlore.dev>
In-Reply-To: <528513.patch.36310c6d3609@nixpkgs.nixlore.dev>
References: <528513@nixpkgs.nixlore.dev> <528513.patch.36310c6d3609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528513#discussion_r3366967910
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1502,11 +1504,15 @@ assertNoAdditions {
> [...]
>      # Patch libgit2 library dependency
> +    # Patch gpgme path
>      postPatch = ''
>        substituteInPlace lua/fugit2/core/libgit2.lua \
>          --replace-fail \
>          'M.library_path = "libgit2"' \
>          'M.library_path = "${lib.getLib libgit2}/lib/libgit2${stdenv.hostPlatform.extensions.sharedLibrary}"'
> +        --replace-fail \

```suggestion
        'M.library_path = "${lib.getLib libgit2}/lib/libgit2${stdenv.hostPlatform.extensions.sharedLibrary}"' \
        --replace-fail \
```

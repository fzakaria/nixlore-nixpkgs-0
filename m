From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVcode: disable update checks and add missing tools
Date: Sun, 12 Apr 2026 21:12:46 +0000
Message-ID: <507400.rc3070179172@nixpkgs.nixlore.dev>
In-Reply-To: <507400.patch.1cbb45d4539c@nixpkgs.nixlore.dev>
References: <507400@nixpkgs.nixlore.dev> <507400.patch.1cbb45d4539c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507400#discussion_r3070179172
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -352,9 +358,13 @@ stdenv.mkDerivation (
>              # for moving files to trash
>              glib
>  
> -            # for launcher script
> +            # for launcher and bundled helper scripts
> +            gawk
> +            glibc.bin

This breaks evaluation on darwin, since `glibc` is Linux-only... (`meta.platforms` only includes Linux):

```
error: Refusing to evaluate package 'glibc-nolibgcc-2.42-51' because it is not available on the requested hostPlatform:
  hostPlatform.system = "aarch64-darwin"
```

Should be conditionally included.:

```nix
++ lib.optional stdenv.hostPlatform.isLinux glibc.bin
```

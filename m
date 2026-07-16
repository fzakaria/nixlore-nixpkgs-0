From: "shouya" <shouya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brscan5: fix pkg and nixos module
Date: Thu, 16 Jul 2026 13:12:34 +0000
Message-ID: <523273.rc3595703970@nixpkgs.nixlore.dev>
In-Reply-To: <523273.rc3292850151@nixpkgs.nixlore.dev>
References: <523273@nixpkgs.nixlore.dev> <523273.rc3292850151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523273#discussion_r3595703970
X-GitHub-Login: shouya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix
> @@ -58,17 +58,17 @@ stdenv.mkDerivation {
> [...]
>      export NIX_REDIRECTS="/etc/opt/brother/scanner/brscan5/=$TARGET_DIR/"
> -
>      printf '${addAllNetDev netDevices}\n'
> -
>      ${addAllNetDev netDevices}
> +
> +    mkdir -p "$out/etc/opt/brother/scanner/brscan5"
> +    mv -T "$TARGET_DIR" "$out/etc/opt/brother/scanner/brscan5"

This is indeed a really tricky case. Here's the thing, `brsaneconfig5` calls shell via `system()` command. According to libredirect.c implementation, the command gets replaced through [`replace_string`](https://github.com/NixOS/nixpkgs/blob/8c91a71d13451abc40eb9dae8910f972f979852f/pkgs/by-name/li/libredirect/libredirect.c#L485C15-L485C29) from the [`system()` rewrite](https://github.com/NixOS/nixpkgs/blob/8c91a71d13451abc40eb9dae8910f972f979852f/pkgs/by-name/li/libredirect/libredirect.c#L508). Because `brsaneconfig5` is already a wrapper with libredirect enabled on `/etc/opt/brother/scanner/brscan5`, the outer layer `$out/etc/opt/brother/scanner/brscan5` containing the path gets rewritten again and now pointing to unwanted location. Using a path like `$out/tmp` avoids the re-redirection.

It's been a while so probably my memory on this issue is not 100% accurate - I just remembered that this bug caused me a lot of headache to pinpoint :) You can verify this by comparing the build of te old & the new package and observe that the config files are not created correctly in `/etc` with the old package.

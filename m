From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 19 Jul 2026 12:07:33 +0000
Message-ID: <481112.rc3610515447@nixpkgs.nixlore.dev>
In-Reply-To: <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3610515447
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -726,11 +312,11 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postInstall = ''
> -    # Avoid a runtime reference to gcc
> -    sed -i $out/lib/grub/*/modinfo.sh -e "/grub_target_cppflags=/ s|'.*'|' '|"
> -    # just adding bash to buildInputs wasn't enough to fix the shebang
> -    substituteInPlace $out/lib/grub/*/modinfo.sh \
> -      --replace ${buildPackages.bash} "/usr/bin/bash"
> +    ## Although usually referencing store paths is a bad idea, the reference to `gcc` inside grub_target_cppflags seems to be completely harmless.

This was added in https://github.com/NixOS/nixpkgs/commit/464350aa0107705570c9c2cb293d291808458307, whose goal was to reduce closure size.

```
$ nix why-depends /nix/store/xa3a9abwxniaq3kncgd6a86lba3p4ran-grub-2.14 /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0
/nix/store/xa3a9abwxniaq3kncgd6a86lba3p4ran-grub-2.14
└───/nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0
 ```

That pulls the full gcc 15 (~342 MB; ~694 MB transitive) into the closure on systems without a C compiler already (ISO, servers, desktops, ...), which 2.12 with the sed doesn't.

Perhaps we should keep the `grub_target_cppflags` sed to avoid increasing this clousre size?
